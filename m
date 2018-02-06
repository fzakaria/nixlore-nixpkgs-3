From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 13:57:03 +0000
Message-ID: <34645.rc166306103@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc166192630@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc166192630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166306103
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -1,11 +1,33 @@
> [...]
> +  };
>  
> +  cross = if buildPlatform != hostPlatform then hostPlatform else null;
> +in
>  stdenv.mkDerivation rec {
> -  name    = "musl-${version}";
> +  name    = "musl-${version}" +
> +    lib.optionalString (cross != null) "-${cross.config}";

Oh! Yes adapter of course does do this, I assumed/guessed this was for libcCross which is a bit "special".

That said, it does result in a lot of redundancy as-is because "build != host" is not how you check "am I being built as libcCross"!  Also it might not be needed even then...yep it sure doesn't appear to be needed then either.

Ah yes, I probably was following along glibc, from before that change.

I'll remove this, although immediately reverting it to avoid mass-rebuild while working on other issues.
