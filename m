From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, binutils: Build cctools targeting macOS on Linux without pointless rebuilds
Date: Tue, 22 May 2018 20:34:25 +0000
Message-ID: <40933.rc190043665@nixpkgs.nixlore.dev>
In-Reply-To: <40933.patch.983e74ae4e90@nixpkgs.nixlore.dev>
References: <40933@nixpkgs.nixlore.dev> <40933.patch.983e74ae4e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40933#discussion_r190043665
X-GitHub-Login: LnL7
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

We don't really want rpaths on darwin, can we keep this for native darwin builds?
