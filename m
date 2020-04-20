From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: example dont work in 15.17.1.4. Including a derivation using callPackage
Date: Mon, 20 Apr 2020 20:22:11 +0000
Message-ID: <72167.c616787319@nixpkgs.nixlore.dev>
In-Reply-To: <72167@nixpkgs.nixlore.dev>
References: <72167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72167#issuecomment-616787319
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a major difference between derivations introduced into pkgs/top-level/python-packages.nix and all other derivations.
As far as I can tell derivations in python-packages.nix automatically get a selected version of buildPythonPackage, while all other derivations need to select their own version of python by using pythonXXXPackages.buildPythonPackage, but I'm not sure that's the only difference.
It can be very confusing if example code doesn't work.
