From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: add mono support
Date: Thu, 07 Jan 2021 03:36:26 +0000
Message-ID: <88006.rc553091042@nixpkgs.nixlore.dev>
In-Reply-To: <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
References: <88006@nixpkgs.nixlore.dev> <88006.patch.a6b1d209b22f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88006#discussion_r553091042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -38,11 +43,38 @@ in stdenv.mkDerivation rec {
> [...]
> +  preBuild = let
> +    monoDeps = import ./mono-deps.nix { inherit fetchurl; };
> +
> +    # Create a temporary Godot binary to generate mono glue code.
> +    monoGlueGenerator = godot.overrideAttrs (oldAttrs: rec {
> +      sconsFlags = "target=release_debug platform=server tools=yes module_mono_enabled=yes mono_glue=no mono_static=yes mono_prefix=${mono}";
> +      outputs = [ "out" ];
> +      installPhase = "mkdir -p $out/bin && cp bin/* $out/bin";

```suggestion
      installPhase = ''
      mkdir -p $out/bin
      cp bin/* $out/bin
    '';
```
