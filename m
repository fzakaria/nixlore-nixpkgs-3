From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hol4 build fails on recent polyml
Date: Mon, 13 Apr 2015 14:59:06 +0000
Message-ID: <7360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7360
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing HOL fails with linking errors similar to
http://comments.gmane.org/gmane.comp.lang.ml.polyml.general/927

Workaround, YMMV:

``` nix
packageOverrides = pkgs: with pkgs; rec {
      polyml = pkgs.stdenv.lib.overrideDerivation pkgs.polyml (oldAttrs: {
             name = "polyml-5.4";
             src = fetchurl {
               url = "mirror://sourceforge/polyml/polyml.5.4.tar.gz";
               sha256 = "1ykbm4zk260dkdr8jl7mjaqxy98h65fq0z82k44b1fp5q8zy5d34";
             };
      });
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7360
