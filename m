From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (nix.package = pkgs.nixUnstable) running basic nix-shell or nix-repl commands causes user to be logged out
Date: Sat, 24 Feb 2018 20:14:00 +0000
Message-ID: <35485.c368256485@nixpkgs.nixlore.dev>
In-Reply-To: <35485@nixpkgs.nixlore.dev>
References: <35485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35485#issuecomment-368256485
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I am using `nix.package = pkgs.nixUnstable;` and am using the new `nix` binary.

Removing those lines, I can now get the technical details (and `nix-repl` works as well)

```
$ nix-shell -p nix-info --run "nix-info -m"                                                       1 ↵
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.20, NixOS, 18.03pre129076.831ef4756e3 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```
