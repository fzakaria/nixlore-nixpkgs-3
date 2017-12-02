From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Bintools Wrapper: Init by refactoring out of cc-wrapper, take 2
Date: Sat, 02 Dec 2017 19:44:22 +0000
Message-ID: <29396.rc154504899@nixpkgs.nixlore.dev>
In-Reply-To: <29396.patch.99806c5e12bd@nixpkgs.nixlore.dev>
References: <29396@nixpkgs.nixlore.dev> <29396.patch.99806c5e12bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29396#discussion_r154504899
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -82,7 +82,8 @@ stdenv.mkDerivation {
>  
>    inherit targetPrefix infixSalt;
>  
> -  outputs = [ "out" "man" ];
> +  outputs  = [ "out" "info" "man" ];
> +  outputsToInstall = [ "out" "info" "man" ];

`outputsToInstall` should be in `meta`, but I'm not certain it's a good thing to set "info" and "man" for these in package definitions.

I believe we mainly should utilize generic ways for this &ndash; for `systemPackages` it seems OK now with `programs.man.enable` etc; for `nix-env` we don't have a way yet #24717.
