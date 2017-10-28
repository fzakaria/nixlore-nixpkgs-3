From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wxwidgets: fix assertion using hide in destroy
Date: Sat, 28 Oct 2017 22:51:26 +0000
Message-ID: <30909.rc147566347@nixpkgs.nixlore.dev>
In-Reply-To: <30909.patch.8cbf83e744c8@nixpkgs.nixlore.dev>
References: <30909@nixpkgs.nixlore.dev> <30909.patch.8cbf83e744c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30909#discussion_r147566347
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/2.8/default.nix b/pkgs/development/libraries/wxwidgets/2.8/default.nix
> @@ -22,6 +22,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkgconfig ];
>  
> +  patches = [
> +   ./patches/fix_assertion_using_hide_in_destroy.diff

The patch should not be placed into the repository but fetched using `fetchurl`.
