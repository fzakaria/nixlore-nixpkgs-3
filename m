From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of "hello" fails on Raspberry Pi
Date: Thu, 19 Nov 2015 09:51:52 +0000
Message-ID: <11018.c158007166@nixpkgs.nixlore.dev>
In-Reply-To: <11018@nixpkgs.nixlore.dev>
References: <11018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11018#issuecomment-158007166
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No luck with that either. 

```
pi@raspberrypi / $ rm -fr /nix/var/nix/profiles/per-user/pi
pi@raspberrypi / $ nix-env --version
nix-env (Nix) 1.10
pi@raspberrypi / $ ls -lha /nix/var/nix/profiles/per-user/
total 8.0K
drwxr-xr-x 2 pi pi 4.0K Nov 19 09:49 .
drwxr-xr-x 3 pi pi 4.0K Nov 18 21:50 ..
pi@raspberrypi / $ nice -n10 nix-env -iA nixpkgs.hello
error: attribute ‘nixpkgs’ in selection path ‘nixpkgs.hello’ not found
pi@raspberrypi / $
```
