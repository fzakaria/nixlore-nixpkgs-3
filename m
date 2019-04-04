From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crumbs: init at version 0.0.3
Date: Thu, 04 Apr 2019 16:03:25 +0000
Message-ID: <58960.rc272252981@nixpkgs.nixlore.dev>
In-Reply-To: <58960.patch.be04b0d977fd@nixpkgs.nixlore.dev>
References: <58960@nixpkgs.nixlore.dev> <58960.patch.be04b0d977fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58960#discussion_r272252981
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/crumbs/default.nix b/pkgs/applications/misc/crumbs/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, automake, autoconf, gzip, ruby, bash }:

```suggestion
{ stdenv, fetchFromGitHub, autoreconfHook, gzip, ruby, bash }:
```
This is the reason of the ofborg error. You can get access to the error message by running `nix-review pr 58960 -p crumbs`:
```
error: while evaluating 'callPackageWith' at /home/symphorien/.cache/nix-review/pr-58960-1/nixpkgs/lib/customisation.nix:108:35, called from /home/symphorien/.cache/nix-review/pr-58960-1/nixpkgs/pkgs/top-level/all-packages.nix:699:12:
while evaluating 'makeOverridable' at /home/symphorien/.cache/nix-review/pr-58960-1/nixpkgs/lib/customisation.nix:67:24, called from /home/symphorien/.cache/nix-review/pr-58960-1/nixpkgs/lib/customisation.nix:112:8:
undefined variable 'autoreconfHook' at /home/symphorien/.cache/nix-review/pr-58960-1/nixpkgs/pkgs/applications/misc/crumbs/default.nix:15:7
```
