From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add `theme` option
Date: Mon, 12 Mar 2018 13:52:13 +0000
Message-ID: <36785.rc173802765@nixpkgs.nixlore.dev>
In-Reply-To: <36785.patch.26a4e02e956e@nixpkgs.nixlore.dev>
References: <36785@nixpkgs.nixlore.dev> <36785.patch.26a4e02e956e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36785#discussion_r173802765
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/wrapper.nix b/pkgs/applications/misc/rofi/wrapper.nix
> @@ -0,0 +1,14 @@
> +{ symlinkJoin, rofi_unwrapped, makeWrapper, theme ? null, lib }:
> +
> +symlinkJoin {

i would use simple ``mkDerivation`` since we only want to link `$out/bin/rofi` in our wrapper and also make it overridable.

```nix
{ stdenv, lib, rofi-unwrapped, makeWrapper, theme ? null }:
let
  wrapper = stdenv.mkDerivation {
    name = "rofi-${version}";
    buildInputs = [ makeWrapper ];
    preferLocalBuild = true;
    passthru = { unwrapped = rofi-unwrapped; };
    buildCommand = ''
      ln -s ${rofi-unwrapped}/bin/rofi
      wrapProgram $out/bin/rofi --add-flags "-theme ${theme}"
    '';
    meta = rofi-unwrapped.meta // {
      # prefer wrapper over the package
      priority = (rofi-unwrapped.meta.priority or 0) -1;
    };
  };
in lib.makeOverridable wrapper
```
