From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Thu, 02 Apr 2020 17:06:09 +0000
Message-ID: <82634.rc402471382@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc402392851@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc402392851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r402471382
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

i've got it evaluating without error for darwin now
i don't have access to a darwin machine, but i'll try the same configuration on nixos tomorrow
`wxPython_4_0` doesn't account for `wxGTK` being `wxmac` on darwin
`libngspice` is currently set to `platforms.linux` though it should support darwin
