From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitFastExport: (old) -> v190107
Date: Sat, 11 May 2019 07:12:15 +0000
Message-ID: <60653.rc283085499@nixpkgs.nixlore.dev>
In-Reply-To: <60653.patch.1d13eb119d68@nixpkgs.nixlore.dev>
References: <60653@nixpkgs.nixlore.dev> <60653.patch.1d13eb119d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60653#discussion_r283085499
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/fast-export/default.nix b/pkgs/applications/version-management/git-and-tools/fast-export/default.nix
> @@ -1,41 +1,42 @@
> [...]
> +{stdenv, fetchgit, mercurial, makeWrapper}:
>  
> -with stdenv.lib;
> -stdenv.mkDerivation {
> -  name = "fast-export";
> +stdenv.mkDerivation rec {
> +  pname = "fast-export";
> +  version = "v190107";

```suggestion
  version = "190107";
```
Version must start by a digit.
