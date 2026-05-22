From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.appendNameservers doesn't do anything
Date: Fri, 22 May 2026 19:49:11 +0000
Message-ID: <65925.c4522257992@nixpkgs.nixlore.dev>
In-Reply-To: <65925@nixpkgs.nixlore.dev>
References: <65925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65925#issuecomment-4522257992
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed something else. Whenever a different / new DNS server is announced via DHCP (or rather requested by the client), `resolvconf` (I guess) notices it and updates `/etc/resolv.conf` accordingly.
The issue with that is that `resolvconf` just uses whatever `resolvconf -l` returns (also present in `/run/resolvconf/keys/NetworkManager`, not sure what comes first), this does **not** include the nameservers added by the dispatcher script.

A small example to make the issue more clear (using `appendNameservers`):

Before DNS servers of DHCP were changes:
```
nameserver 192.168.178.1 # from DHCP
nameserver 9.9.9.9             # from appendNameservers
```
After DHCP config change:
```
nameserver 192.168.178.1 # from DHCP (old)
nameserver 192.168.178.2 # from DHCP (new)
```

(`9.9.9.9` is suddenly gone and will only come back when restarting or `nmcli connection up`)

That's another not so nice side effect of using `resolvconf` together with `appendNameservers` 🙁 

**EDIT**: this also happens when I disable `resolvconf` (`networking.resolvconf.enable = false;`) and set `networking.networkmanager.settings.main.rc-manager` to `"file"`. So maybe that a "feature" of NetworkManager?
