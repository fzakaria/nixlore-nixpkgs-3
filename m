From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bower2nix needs documentation
Date: Wed, 26 Aug 2015 15:51:39 +0000
Message-ID: <9459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9459
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bower2nix` in my project root gives me something like this:

``` nix
{ fetchbower, buildEnv }:
buildEnv { name = "bower-env"; ignoreCollisions = true; paths = [
  (fetchbower "tipsy" "0.1.7" "*" "0ldkxrl2vklw40afji09kmq1qqw71w1df77fp0bsv8ndnhnrdhr8")
  (fetchbower "foundation" "5.5.2" "*" "0p2qky2wq1b3iwg3nqawwagxwlm3m3szrqiy03l92pz9f649l0p1")
  (fetchbower "modernizr" "2.8.3" "*" "004z6viddb30dc7ygm175hvky7f23mfp5lriqxk187p6bggy7b6h")
  (fetchbower "jquery" "2.1.4" "*" "1hj2a4dgpgihxzg3f944gy77yqpfrj6213ilf5hjaa7cpzr1qz7i")
  (fetchbower "fontawesome" "4.4.0" "*" "0jy78jsyd705ccvmqgj9c78qi4jp6qivhkmn0yxdjqskf0243qzh")
]; }
```

During the project build phase, ideally all of those bower packages would be symlinks inside bower_components. I don't know what the accepted way is to link them. Until now, I used this script:

``` nix
pkgs.stdenv.lib.concatStringsSep "\n"
   (builtins.map (p:
     let drv = builtins.parseDrvName p.name;
     in "ln -sv ${p}/packages/*/* bower_components/${drv.name}")
   env.paths)
```

But `paths` is no longer exposed on `buildEnv`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9459
