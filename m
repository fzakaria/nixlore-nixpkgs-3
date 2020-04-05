From: "MilesBreslin" <MilesBreslin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: Fix configuration file
Date: Sun, 05 Apr 2020 06:12:29 +0000
Message-ID: <80878.c609365020@nixpkgs.nixlore.dev>
In-Reply-To: <80878@nixpkgs.nixlore.dev>
References: <80878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80878#issuecomment-609365020
X-GitHub-Login: MilesBreslin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse There is a derivation override that allows for configuration. This configuration is done via a header file compiled into the executable. The package itself is not broken on master, but the configuration via this previously available method is and has been since v2.1, when nnn changed its repository layout. My commit changes the location that the config attribute adds the header file prior to building to the location that works with v2.1+.

To show a test case, here is a nix statement which will evalutate to a derivation. Stick it in a nix-shell, nix-build or whatever, but this includes 2 versions, my version and a recent master branch. Change the pkgs statement to reflect which one you are building. This uses my configuration for nnn, which sets k to down and l to up. The current master branch ignores the configuration and will compile successfully, but my commit will use the given config file and apply it to the application.

```
let
    pkgs = import (builtins.fetchTarball pullRequest) {};
    pullRequest = {
        url="https://github.com/MilesBreslin/nixpkgs/archive/7fae3b1ca80e844adfddee837f681916dec90811.tar.gz";
        sha256="00zv7qic9y66wrrgh7w2qnfhck7m68jsl4dw0733cp28q8h7r501";
    };
    master = {
        url="https://github.com/nixos/nixpkgs/archive/f0959a7b0c4d9e9b51aa7e7ea32615468341ddbd.tar.gz";
        sha256="0v3i6g0yln9jfr9ymqmbh470xk1qila6xjac5l2c4qq9mm2nnc6j";
    }; 
    conf = builtins.readFile (pkgs.fetchurl {
        url="https://gist.github.com/MilesBreslin/2881e1551583073388c478bfb9981e3e/raw/49837f2b29f3a084a4d3d403d67e81555dfb7d1c/config.h";
        sha256="0cjx5vwgx9bs9z3ms2wwrhj3dnpqyyvbqck9a8pkshq7jlspizlr";
    });
in pkgs.nnn.override {inherit conf;}
```
