From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: fix build with new Darwin stdenv
Date: Tue, 21 May 2019 00:36:44 +0000
Message-ID: <61733.rc285814353@nixpkgs.nixlore.dev>
In-Reply-To: <61733.patch.652045176c7b@nixpkgs.nixlore.dev>
References: <61733@nixpkgs.nixlore.dev> <61733.patch.652045176c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61733#discussion_r285814353
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
> @@ -27,7 +27,14 @@ in stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  patches = ./zenmap.patch;
> +  patches = [ ./zenmap.patch ]
> +    ++ optional stdenv.cc.isClang (
> +      # https://github.com/nmap/nmap/pull/1363
> +      fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/nmap/nmap/pull/1363.diff";

please use the specific commit, because the PR contents are prone to change
```suggestion
        url = "https://github.com/nmap/nmap/commit/5bbe66f1bd8cbd3718f5805139e2e8139e6849bb.patch";
```
