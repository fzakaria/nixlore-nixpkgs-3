From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libocsync.so.0 not found after Owncloud client upgrade.
Date: Tue, 10 May 2016 22:01:43 +0000
Message-ID: <15130.c218305197@nixpkgs.nixlore.dev>
In-Reply-To: <15130@nixpkgs.nixlore.dev>
References: <15130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15130#issuecomment-218305197
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this error. Until the package is fixed in the channel you can do an override of the package and uncomment the commented configurephase. 

``` haskell
packageOverrides = pkgs: rec {
  myowncloudclient = pkgs.stdenv.lib.overrideDerivation pkgs.owncloudclient (oldAttrs: {
    configurePhase = ''
        mkdir build
        cd build
        cmake -DBUILD_WITH_QT4=on \
        -DCMAKE_INSTALL_PREFIX=$out \
        -DCMAKE_BUILD_TYPE=Release \
        ..
        '';
      });
  }; 

```

This worked for me.
