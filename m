From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 11:52:24 +0000
Message-ID: <50302.rc233006245@nixpkgs.nixlore.dev>
In-Reply-To: <50302.patch.d04a1265a118@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev> <50302.patch.d04a1265a118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#discussion_r233006245
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -8,30 +8,40 @@ stdenv.mkDerivation {
>      cp ${./test.c} test.c
>    '';
>  
> -  shlibext = stdenv.targetPlatform.extensions.sharedLibrary;
> +  libName = "libredirect" + stdenv.targetPlatform.extensions.sharedLibrary;

:+1:
