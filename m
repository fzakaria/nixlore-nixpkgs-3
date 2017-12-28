From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitschemeX11: init at 9.2
Date: Thu, 28 Dec 2017 19:09:18 +0000
Message-ID: <33100.rc158986671@nixpkgs.nixlore.dev>
In-Reply-To: <33100.patch.afd198f0f49c@nixpkgs.nixlore.dev>
References: <33100@nixpkgs.nixlore.dev> <33100.patch.afd198f0f49c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33100#discussion_r158986671
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mit-scheme/default.nix b/pkgs/development/compilers/mit-scheme/default.nix
> @@ -9,7 +10,7 @@ let
>           else                         "";
>  in
>  stdenv.mkDerivation {
> -  name = "mit-scheme-${version}";
> +  name = if enableX11 then "mit-scheme-x11-${version}" else "mit-scheme-${version}";

Could be `name = "mit-scheme${stdenv.lib.optionalString enableX11 "-x11"}-${version}";`
