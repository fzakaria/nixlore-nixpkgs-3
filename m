From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: Cleanup of Nix
Date: Fri, 25 Aug 2017 19:36:45 +0000
Message-ID: <28556.rc135337721@nixpkgs.nixlore.dev>
In-Reply-To: <28556.patch.df7c305c4cba@nixpkgs.nixlore.dev>
References: <28556@nixpkgs.nixlore.dev> <28556.patch.df7c305c4cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28556#discussion_r135337721
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -320,15 +234,129 @@ stdenv.mkDerivation {
>  
>      + optionalString cc.langVhdl or false ''
>        ln -s $ccPath/${prefix}ghdl $out/bin/${prefix}ghdl
> +    '';
> +
> +  propagatedBuildInputs = extraPackages;

This was tantamount `propagatedNativeBuildInputs` before, but it doesn't (currently) make a difference with native, and this is more correct with cross.
