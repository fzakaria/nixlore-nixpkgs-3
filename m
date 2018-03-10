From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.regex: fix darwin build
Date: Sat, 10 Mar 2018 10:54:33 +0000
Message-ID: <36742.rc173619059@nixpkgs.nixlore.dev>
In-Reply-To: <36742.patch.d289736defcd@nixpkgs.nixlore.dev>
References: <36742@nixpkgs.nixlore.dev> <36742.patch.d289736defcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36742#discussion_r173619059
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
> @@ -13,11 +13,16 @@ buildPythonPackage rec {
> [...]
> +  '';
> +
>    meta = {
>      description = "Alternative regular expression module, to replace re";
>      homepage = https://bitbucket.org/mrabarnett/mrab-regex;
>      license = lib.licenses.psfl;
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;

this attribute can be dropped
