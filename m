From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_legacy304: fix evaluation on 16.03
Date: Wed, 09 Mar 2016 23:31:09 +0000
Message-ID: <13799.c194565662@nixpkgs.nixlore.dev>
In-Reply-To: <13799@nixpkgs.nixlore.dev>
References: <13799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13799#issuecomment-194565662
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## No longer relevant.

For whatever reason, nox-review still can't build this here:

```
[grahamc@sc:~/nixpkgs/nixpkgs]$ nix-shell -p nox --run "nox-review pr 13799"
=== Reviewing PR 13799 : nvidia_x11_legacy304: fix evaluation on 16.03
==> We're in a git repo, trying to fetch it
==> Fetching base (release-16.03)
==> Fetching PR
==> Fetching extra history for merging
==> Merging PR into base
Auto packing the repository in background for optimum performance.
See "git help gc" for manual housekeeping.
error: while querying the derivation named ‘nvidia-x11-304.125-3.10.99’:
while evaluating the attribute ‘patches’ of the derivation ‘nvidia-x11-304.125-3.10.99’ at /home/grahamc/.nox/nixpkgs/pkgs/os-specific/linux/nvidia-x11/legacy304.nix:14:3:
getting attributes of path ‘/home/grahamc/.nox/nixpkgs/pkgs/os-specific/linux/nvidia-x11/nvidia-340.76-kernel-4.0.patch’: No such file or directory
```

but I don't understand why, I thought I did this correctly.
