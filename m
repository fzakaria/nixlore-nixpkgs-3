From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unit ordering cycle
Date: Mon, 19 Nov 2018 12:12:55 +0000
Message-ID: <47474.c439873040@nixpkgs.nixlore.dev>
In-Reply-To: <47474@nixpkgs.nixlore.dev>
References: <47474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47474#issuecomment-439873040
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue here:
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 18.09.1363.b37872d4268 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1363.b37872d4268"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Log says:
```
Nov 19 13:02:41 bahru systemd[1]: sysinit.target: Found ordering cycle on systemd-timesyncd.service/start
Nov 19 13:02:41 bahru systemd[1]: sysinit.target: Found dependency on tmp.mount/start
Nov 19 13:02:41 bahru systemd[1]: sysinit.target: Found dependency on swap.target/start
Nov 19 13:02:41 bahru systemd[1]: sysinit.target: Found dependency on dev-zram1.swap/start
Nov 19 13:02:41 bahru systemd[1]: sysinit.target: Found dependency on zram-init-zram1.service/start
Nov 19 13:02:41 bahru systemd[1]: sysinit.target: Found dependency on zram-reloader.service/start
Nov 19 13:02:41 bahru systemd[1]: sysinit.target: Found dependency on basic.target/start
Nov 19 13:02:41 bahru systemd[1]: sysinit.target: Found dependency on sockets.target/start
Nov 19 13:02:41 bahru systemd[1]: sysinit.target: Found dependency on dbus.socket/start
Nov 19 13:02:41 bahru systemd[1]: sysinit.target: Found dependency on sysinit.target/start
Nov 19 13:02:41 bahru systemd[1]: sysinit.target: Job systemd-timesyncd.service/start deleted to break ordering cycle star>
```
