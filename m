From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: fix build on aarch64
Date: Tue, 04 Feb 2020 08:11:29 +0000
Message-ID: <79106.rc374523905@nixpkgs.nixlore.dev>
In-Reply-To: <79106.patch.56dcbc391acc@nixpkgs.nixlore.dev>
References: <79106@nixpkgs.nixlore.dev> <79106.patch.56dcbc391acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79106#discussion_r374523905
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/build-bs-platform.nix b/pkgs/development/compilers/bs-platform/build-bs-platform.nix
> @@ -30,9 +30,7 @@ stdenv.mkDerivation {
>      cp ${custom-ninja}/bin/ninja vendor/ninja/snapshot/ninja.linux
>    '';
>  
> -  configurePhase = ''
> -    node scripts/ninja.js config
> -  '';
> +  dontConfigure = true;

do you mind leaving a comment, so we don't stumble upon this again
```suggestion
  # avoid building the development version, will break aarch64 build
  dontConfigure = true;
```
