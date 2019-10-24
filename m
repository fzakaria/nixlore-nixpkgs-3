From: "masaeedu" <masaeedu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4v: explicitly depend on openssl 1.0 series
Date: Thu, 24 Oct 2019 22:32:43 +0000
Message-ID: <71301.c546129201@nixpkgs.nixlore.dev>
In-Reply-To: <71301@nixpkgs.nixlore.dev>
References: <71301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71301#issuecomment-546129201
X-GitHub-Login: masaeedu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying out the change by sticking the following in my `config.nix`:

```
  packageOverrides = pkgs: {
    p4v = pkgs.p4v.overrideAttrs (_: {
      ldLibraryPath = with pkgs; with pkgs.qt5; lib.makeLibraryPath [
        stdenv.cc.cc.lib
        qtbase
        qtmultimedia
        qtscript
        qtsensors
        qtwebkit
        openssl_1_0_2
      ];
    });
  };
```

But it seems like after doing that, then `nix-env -e p4v` and then `nix-env -iA nixpkgs.p4v`, I still get the SSL related error when I run any perforce tools.
