From: "Andrei-Pozolotin" <Andrei-Pozolotin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-nspawn can not start nixos-on-nixos
Date: Fri, 11 May 2018 20:37:10 +0000
Message-ID: <40367.c388478971@nixpkgs.nixlore.dev>
In-Reply-To: <40367@nixpkgs.nixlore.dev>
References: <40367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40367#issuecomment-388478971
X-GitHub-Login: Andrei-Pozolotin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another issue is that `systemd-nspawn --boot` expects 3 hard coded `init` locations:
https://github.com/systemd/systemd/blob/master/src/nspawn/nspawn.c#L2468
```
exec_target = "/usr/lib/systemd/systemd, /lib/systemd/systemd, /sbin/init";
```
none of which are provided by current
```
nix build -f '<nixpkgs/nixos>' system
```
