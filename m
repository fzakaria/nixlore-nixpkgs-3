From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't set cxx_stdlib when nativeTools on linux
Date: Sat, 09 Dec 2017 17:11:17 +0000
Message-ID: <32498.rc155927307@nixpkgs.nixlore.dev>
In-Reply-To: <32498.rc155915854@nixpkgs.nixlore.dev>
References: <32498@nixpkgs.nixlore.dev> <32498.rc155915854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32498#discussion_r155927307
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -46,7 +46,7 @@ let
>    # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
>    coreutils_bin = if nativeTools then "" else getBin coreutils;
>  
> -  default_cxx_stdlib_compile=optionalString (targetPlatform.isLinux && !(cc.isGNU or false))
> +  default_cxx_stdlib_compile=optionalString (!nativeTools && targetPlatform.isLinux && !(cc.isGNU or false))

Do I mean clang where? In this case it's just about when `cc` is null (so we don't really know what the compiler is).
