From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tkinter: fix darwin build
Date: Sun, 18 Mar 2018 13:24:10 +0000
Message-ID: <37141.c373998837@nixpkgs.nixlore.dev>
In-Reply-To: <37141@nixpkgs.nixlore.dev>
References: <37141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37141#issuecomment-373998837
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't evaluate on Darwin because it is not supported on Darwin:

```
grahamc@Morbo> HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-instantiate ./default.nix -A pythonPackages.tkinter --option restrict-eval true --option build-timeout 1800 --argstr system x86_64-darwin --show-trace
error: while evaluating the attribute ‘handled’ at /home/grahamc/projects/nixpkgs/pkgs/stdenv/generic/check-meta.nix:203:3:
while evaluating ‘handleEvalIssue’ at /home/grahamc/projects/nixpkgs/pkgs/stdenv/generic/check-meta.nix:126:21, called from /home/grahamc/projects/nixpkgs/pkgs/stdenv/generic/check-meta.nix:204:10:
Package ‘python2.7-tkinter-2.7.14’ in /home/grahamc/projects/nixpkgs/pkgs/development/interpreters/python/cpython/2.7/default.nix:245 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.
```
