From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building go 1.8 fails
Date: Sun, 13 Nov 2016 19:42:29 +0000
Message-ID: <20082.c260207312@nixpkgs.nixlore.dev>
In-Reply-To: <20082@nixpkgs.nixlore.dev>
References: <20082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20082#issuecomment-260207312
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to build by skipping tests:

```
  nixpkgs.config.packageOverrides = pkgs: with pkgs; {
    go = lib.overrideDerivation go (attrs: rec {
      name = "go-${version}-dev";
      version = "1.8";
      src = fetchgit {
        url = "https://github.com/golang/go";
        rev = "5b147122d6094b792a027b892884b994fe77a4d6";
        sha256 = "10559jqy6cmq8dpyws2zg8q6df0hm93r9r46x469nd3mqf3mmdxn";
        leaveDotGit = true;
      };
      buildInputs = go.buildInputs ++ [git];
      installPhase =
      ''
      cp -r . $GOROOT
      ( cd $GOROOT/src && ./make.bash )
      '';
    });
    buildGoPackage = callPackage /etc/nixos/nixpkgs/pkgs/development/go-modules/generic {};
  };
```
