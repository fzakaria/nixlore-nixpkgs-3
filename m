From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Thu, 02 Apr 2020 15:35:04 +0000
Message-ID: <82634.rc402409354@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc402392851@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc402392851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r402409354
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -35,17 +35,16 @@ let
>    python = python3;
>    wxPython = python3Packages.wxPython_4_0;
>  
> -  libraries = callPackages ./libraries.nix versionConfig.libVersion;
> +in
> +stdenv.mkDerivation rec {
> +
> +  passthru.libraries = callPackages ./libraries.nix versionConfig.libVersion;

i added `hydraPlatforms` to `mkLib` to guard against attempting to build `packages3d` on hydra in case it's ever figured out to make the components build on their own.
i don't see how `nix-env` relates to this.
your (approx.) line from 82760: `echo ":p { inherit kicad-small kicad-unstable-small; }" | nix repl ./pkgs/top-level/release.nix`
reveals `wxwidgets-3.1.2` and `3.0.4` are not supported on `x86_64-darwin`, but otherwise seems to evaluate.
