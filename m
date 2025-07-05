From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 09:55:33 +0000
Message-ID: <371092.rc2187033417@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.d47021c33587@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.d47021c33587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187033417
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250705095533.okFPY8AjNM-dC1rGCusqLmoJn02Uer3YYPgaG8qRKN8@z>

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -314,7 +314,7 @@ let
>        crossSystem = {
>          isStatic = true;
>          config = lib.systems.parse.tripleFromSystem (
> -          if stdenv.hostPlatform.isLinux then
> +          if stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMlibc then

Would probably make more sense for this to check for GNU, or we'll be excepting every new libc from it.
