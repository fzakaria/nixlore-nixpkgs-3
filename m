From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: 2018.10.06 -> 2019.01.01
Date: Sat, 20 Jun 2020 18:41:21 +0000
Message-ID: <85576.rc443151240@nixpkgs.nixlore.dev>
In-Reply-To: <85576.patch.37d231adfebe@nixpkgs.nixlore.dev>
References: <85576@nixpkgs.nixlore.dev> <85576.patch.37d231adfebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85576#discussion_r443151240
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
> @@ -19,14 +19,15 @@ let
>  
>  in
>  
> -stdenv.mkDerivation {
> -  name = "gargoyle-2018-10-06";
> +stdenv.mkDerivation rec {
> +  name = "gargoyle";

```suggestion
  pname = "gargoyle";
```

Note that this should be `pname`, not `name`. `name` is defined in terms of `pname` and `version`.
