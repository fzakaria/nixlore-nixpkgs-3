From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Wed, 05 Feb 2020 14:05:11 +0000
Message-ID: <79115.rc375273075@nixpkgs.nixlore.dev>
In-Reply-To: <79115.patch.94b2596540cd@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev> <79115.patch.94b2596540cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#discussion_r375273075
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -367,12 +307,11 @@ stdenv.mkDerivation (rec {
> [...]
>    } // lib.optionalAttrs gtk3Support { inherit gtk3; };
>  
> -} //
> -# the build system verifies checksums of the bundled rust sources
> -# ./third_party/rust is be patched by our libtool fixup code in stdenv
> -# unfortunately we can't just set this to `false` when we do not want it.
> -# See https://github.com/NixOS/nixpkgs/issues/77289 for more details
> -lib.optionalAttrs (lib.versionAtLeast ffversion "72") {

IIRC we still support 68-esr so this must stay, right?
