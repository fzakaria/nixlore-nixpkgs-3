From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: update monero to v0.14.0.2
Date: Sun, 10 Mar 2019 13:23:23 +0000
Message-ID: <57247.c471302304@nixpkgs.nixlore.dev>
In-Reply-To: <57247@nixpkgs.nixlore.dev>
References: <57247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57247#issuecomment-471302304
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch currently fails to apply (i'm going to bed now, maybe someone else can fix?)

@rnhmjoj @ehmry

```
[thedavidmeister@nixos:~/nixpkgs]$ nix-shell -p nox --run "nox-review pr 57247"
=== Reviewing PR 57247 : WIP: update monero to v0.14.0.2
==> We're in a git repo, trying to fetch it
==> Fetching base (master)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
Building in /run/user/1000/nox-review-v10f3mzu: monero monero-gui
Invoking nix-build -A monero -A monero-gui /home/thedavidmeister/.nox/nixpkgs
these derivations will be built:
  /nix/store/ybz1z0fyn2mnxyfc8d1fjgzqa0ihs394-monero-gui-0.14.0.0.drv
building '/nix/store/ybz1z0fyn2mnxyfc8d1fjgzqa0ihs394-monero-gui-0.14.0.0.drv'...
unpacking sources
unpacking source archive /nix/store/9b85lmw4m991r1k70pxn6jv08kim9jv9-source
source root is source
patching sources
applying patch /nix/store/995jvgwy92jsh7ajqmqkh2fqgci0zbv4-move-log-file.patch
patching file main.cpp
Hunk #1 succeeded at 119 (offset 4 lines).
patching file Logger.cpp
Hunk #1 FAILED at 15.
1 out of 1 hunk FAILED -- saving rejects to file Logger.cpp.rej
builder for '/nix/store/ybz1z0fyn2mnxyfc8d1fjgzqa0ihs394-monero-gui-0.14.0.0.drv' failed with exit code 1
error: build of '/nix/store/ybz1z0fyn2mnxyfc8d1fjgzqa0ihs394-monero-gui-0.14.0.0.drv' failed
The invocation of "nix-build -A monero -A monero-gui /home/thedavidmeister/.nox/nixpkgs" failed
```
