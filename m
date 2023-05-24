From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting socket units
Date: Wed, 24 May 2023 15:09:12 +0000
Message-ID: <73853.c1561340526@nixpkgs.nixlore.dev>
In-Reply-To: <73853@nixpkgs.nixlore.dev>
References: <73853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73853#issuecomment-1561340526
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @domenkozar said, it indeed has a problem when restarting socket-activated services.

The meaning of socket activation is:
> If a service dies, its listening socket stays around, not losing a single message. After a restart of the crashed service it can continue right where it left off. If a service is upgraded we can restart the service while keeping around its sockets, thus ensuring the service is continuously responsive. Not a single connection is lost during the upgrade.
-- http://0pointer.de/blog/projects/socket-activation.html

If we restart the `*.socket` when restarting `*.service`, then the messages in the listening socket are dropped. Then, We get no benefit from **socket-activation services**.

If I understand [this code](https://github.com/NixOS/nixpkgs/blob/4d2b37a84fad1091b9de401eb450aae66f1a741e/nixos/modules/system/activation/switch-to-configuration.pl#L464) right, we are restarting all the `*.service` related `*.socket` when the `*.service` is changed.

IMHO, a better strategy should be:

1. If a `*.socket` is added to current configuration, then start it.
2. If a `*.socket` is changed, then restart it. 
3. If a `*.socket` is not changed, then do nothing.
4. If a `*.socket` is removed from current configuration, then stop it.

---

Currently, I use a workaround to keep `*.socket` running —— creating `*.socket` and `*.service` with different name, for example: 

Generated `my-app-persistent.socket`: 
```ini
# ...

[Socket]
Service=my-app.service   # link to the service

# ...
```

Generated `my-app.service`:
```ini
# ...
[Unit]
After=network.target my-app-persistent.socket      # link to the socket
BindsTo=my-app-persistent.socket                   # link to the socket
Requires=network.target my-app-persistent.socket   # link to the socket
# ...
```

The basic idea is to decouple the socket and service, so that Nix cannot directly analyze their 
 relationship(hence Nix can do nothing), and then establish the relationship manually.
 
This is ugly but works. 

> For Nix, I am still a beginner and I hope to have the ability to fix this issue one day.
