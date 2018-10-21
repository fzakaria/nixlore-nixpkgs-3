From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: Introduce several tweaks to systemd-nspawn from upstream systemd
Date: Sun, 21 Oct 2018 10:16:47 +0000
Message-ID: <48771.c431656182@nixpkgs.nixlore.dev>
In-Reply-To: <48771@nixpkgs.nixlore.dev>
References: <48771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48771#issuecomment-431656182
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 nix-build -I nixpkgs=.  ./nixos/tests/containers-tmpfs.nix
```
seems to fail

```
machine: output:
error: command `nixos-container run tmpfs -- mountpoint -q /var 2>/dev/null' did not succeed (exit code 1)
command `nixos-container run tmpfs -- mountpoint -q /var 2>/dev/null' did not succeed (exit code 1)
cleaning up
killing machine (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
builder for '/nix/store/jc14mfzb7khf000fr8c9ipcp6pxjgw3y-vm-test-run-containers-tmpfs.drv' failed with exit code 255
error: build of '/nix/store/jc14mfzb7khf000fr8c9ipcp6pxjgw3y-vm-test-run-containers-tmpfs.drv' failed

```
