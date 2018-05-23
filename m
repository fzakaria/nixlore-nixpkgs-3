From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, binutils: Build cctools targeting macOS on Linux without pointless rebuilds
Date: Wed, 23 May 2018 04:41:32 +0000
Message-ID: <40933.rc190121263@nixpkgs.nixlore.dev>
In-Reply-To: <40933.rc190043665@nixpkgs.nixlore.dev>
References: <40933@nixpkgs.nixlore.dev> <40933.rc190043665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40933#discussion_r190121263
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -90,9 +90,14 @@ let
> [...]
> -        export NIX_TARGET_DONT_SET_RPATH=1
> -      '';
> +      ''
> +      # TODO this should be uncommented, but it causes stupid mass rebuilds. I
> +      # think the best solution would just be to fixup linux RPATHs so we don't
> +      # need to set `-rpath` anywhere.
> +      # + lib.optionalString targetPlatform.isDarwin ''
> +      #   export NIX_TARGET_DONT_SET_RPATH=1

Yeah due to the way cc-wrapper works, mapping these to the infix salt, it will also do `depsTargetTarget` (intended effect of `NIX_TARGET_DONT_SET_RPATH`) for native builds. Yay impurities!
