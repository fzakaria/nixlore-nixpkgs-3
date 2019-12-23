From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nginx: don't hide nginx config errors on nixos-rebuild --switch with reload enabled
Date: Mon, 23 Dec 2019 11:18:04 +0000
Message-ID: <76179.c568447066@nixpkgs.nixlore.dev>
In-Reply-To: <76179@nixpkgs.nixlore.dev>
References: <76179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76179#issuecomment-568447066
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 you are right, the `systemctl reload` was redundant. However I now changed it a bit - it doesn't reload nginx, but only checks config file for errors.

The reason I still do `systemctl reload` is to create an entry in log file for `nginx.service`:
```
# journalctl -u nginx | tail -n2
Dec 23 09:35:07 c1 systemd[1]: Reloading Nginx Web Server.
Dec 23 09:35:07 c1 systemd[1]: Reloaded Nginx Web Server.
```
I can implement that with running logger manually from reload script. Do you think it is better to run logger explicitly, rather than relying on `systemd reload`?

I also removed `stopIfChanged = false;`. Due to how nixos activation works, on nginx confiuration change it tries to a) restart `nginx-config-reload.service` and b) start `multi-user.target`. If there is an error in config, it will fail twice - first time during restart, second time during start, because those are done as separate systemctl commands. In some cases (DNS lookup error) this may cause very long activation delay.

However, if unit is stopped first, then activate starts both `nginx-config-reload.service` and `multi-user.target` together, which produces only one failure.
