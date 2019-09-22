From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: Simplify custom build process
Date: Sun, 22 Sep 2019 19:20:27 +0000
Message-ID: <69219.rc326915455@nixpkgs.nixlore.dev>
In-Reply-To: <69219.rc326912605@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev> <69219.rc326912605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219#discussion_r326915455
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -1,83 +1,60 @@
> [...]
> -  fetchFromGitHub, fetchurl,
> -  nodejs, ttfautohint-nox, otfcc,
> +{ stdenv, lib, pkgs
> +, nodejs, remarshal, ttfautohint-nox, otfcc
>  
> -  # Custom font set options.
> -  # See https://github.com/be5invis/Iosevka#build-your-own-style
> -  design ? [], upright ? [], italic ? [], oblique ? [],

@ttuegel for reference, here's the overlay I used to test the build. You could also add the other options (upright, italic, oblique) and they would be converted. Having to add the family is the only difference, which is what I was asking about before :)

```
iosevka = super.iosevka.override {
  set = "expanded";

  privateBuildPlan = {
    family = "Iosevka Expanded";

    design = [
      "sans"
      "expanded"
    ];
  };
};
```
