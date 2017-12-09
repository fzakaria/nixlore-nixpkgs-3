From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't set cxx_stdlib when nativeTools on linux
Date: Sat, 09 Dec 2017 07:39:01 +0000
Message-ID: <32498.rc155915854@nixpkgs.nixlore.dev>
In-Reply-To: <32498.patch.0c62b7cd7468@nixpkgs.nixlore.dev>
References: <32498@nixpkgs.nixlore.dev> <32498.patch.0c62b7cd7468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32498#discussion_r155915854
X-GitHub-Login: Mic92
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

`gcc` should usually not receive these arguments because of `!cc.isGNU`. Do you mean clang?
