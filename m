From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pycrypto: deprecate in favor of pycryptodome
Date: Tue, 02 Oct 2018 13:27:00 +0000
Message-ID: <21671.c426272923@nixpkgs.nixlore.dev>
In-Reply-To: <21671@nixpkgs.nixlore.dev>
References: <21671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21671#issuecomment-426272923
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this is possible with an override, too. For potr I use something like

    nixpkgs.config.packageOverrides = pkgs: {
      python3Packages = pkgs.python3Packages.override {
        overrides = self: super: {
          pycrypto-original = self.callPackage ./pycrypto.nix { };
          potr = super.potr.overridePythonAttrs {
            pycrypto = self.pycrypto-original;
            propagatedBuildInputs = [ self.pycrypto-original ];
          };
        };
      };
    };

with pycrypto.nix from https://raw.githubusercontent.com/mayflower/nixpkgs/master/pkgs/development/python-modules/pycrypto-original/default.nix

Although I think all this is temporary and should be solved in another, better way,.
