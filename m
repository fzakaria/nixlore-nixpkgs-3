From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Thu, 02 Apr 2020 15:13:21 +0000
Message-ID: <82634.rc402392851@nixpkgs.nixlore.dev>
In-Reply-To: <82634.patch.1059fdf1433b@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.patch.1059fdf1433b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r402392851
X-GitHub-Login: veprbl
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

I don't think this is going to work. My understanding is that "nix-env" does not recurse into a derivation as if it was an attrset, neither will our release jobset (see https://github.com/NixOS/nixpkgs/pull/82760#issue-389547299 on how I was checking it there).
