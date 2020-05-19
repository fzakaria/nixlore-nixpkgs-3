From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreswan: 3.31 -> 3.32
Date: Tue, 19 May 2020 08:42:59 +0000
Message-ID: <88098.c630677235@nixpkgs.nixlore.dev>
In-Reply-To: <88098@nixpkgs.nixlore.dev>
References: <88098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88098#issuecomment-630677235
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash-slinger failing build is not caused by this PR:
```
[libreswan-3.32] ~/work/nixpkgs
mmilata@amd% nix-build -A hash-slinger
error: Package ‘pyunbound-1.9.3’ in /home/mmilata/work/nixpkgs/pkgs/tools/networking/unbound/python.nix:58 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
