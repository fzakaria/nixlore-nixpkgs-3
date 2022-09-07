From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-pdf: init at 3.0.1
Date: Wed, 07 Sep 2022 08:02:49 +0000
Message-ID: <82270.c1239047993@nixpkgs.nixlore.dev>
In-Reply-To: <82270@nixpkgs.nixlore.dev>
References: <82270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82270#issuecomment-1239047993
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a really cool addition. Might need an update
```
$ git merge --no-commit --no-ff c1d52ea4c4818e994b646e1a2c5cbb26301d72e4
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
error: attribute 'lib' missing

       at /home/onny/.cache/nixpkgs-review/pr-82270/nixpkgs/pkgs/misc/cups/drivers/cups-pdf/default.nix:56:15:

           55|
           56|   meta = with stdenv.lib; {
             |               ^
           57|     description = "A virtual PDF printer for CUPS";
       Did you mean glibc?
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/migyqw96w36hb22cyh5sjv07l6khnd4f-nixpkgs-review-2.7.0/lib/python3.10/site-packages/nixpkgs_review/nix/evalAttrs.nix { allowAliases = false; attr-json = /tmp/tmp64_pxdae; }) failed to run, /tmp/tmp64_pxdae was stored inspection
https://github.com/NixOS/nixpkgs/pull/82270 failed to build
$ git worktree prune
```
