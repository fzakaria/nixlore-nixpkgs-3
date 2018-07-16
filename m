From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python environment with package collisions
Date: Mon, 16 Jul 2018 09:32:23 +0000
Message-ID: <43573.c405193505@nixpkgs.nixlore.dev>
In-Reply-To: <43573@nixpkgs.nixlore.dev>
References: <43573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43573#issuecomment-405193505
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it allows us to build something like this:
```
with import <nixpkgs> {};

( let
         scipy = pkgs.python36Packages.scipy.overridePythonAttrs(old: rec {
           numpy = default_numpy;

           pname = "scipy";
           version = "0.19.1";
           src = pkgs.python36Packages.fetchPypi {
             inherit pname version;
             sha256 = "a19a2ca7a7336495ec180adeaa0dfdcf41e96dbbee90d51c3ed828ba570884e6";
           };
         });

         default_numpy = pkgs.python36Packages.numpy.overridePythonAttrs(old: rec {

         });


         my_numpy = pkgs.python36Packages.numpy.overridePythonAttrs(old: rec {
           pname = "numpy";
           version = "1.13.3";
           src = pkgs.python36Packages.fetchPypi {
              inherit pname version;
              extension = "zip";
              sha256 = "36ee86d5adbabc4fa2643a073f93d5504bdfed37a149a3a49f4dde259f35a750";
           };
           catchConflicts = false;
         });

  in pkgs.python36.buildEnv.override rec {
    ignoreCollisions = true;
    extraLibs = with pkgs.python36Packages; [ my_numpy scipy ];
}
).env
```
Am I right that scipy uses default_numpy in build-time and my_numpy in runtime? If it's so, I guess it's a very cool feature for python development on nix. I've tested it with changing my_numpy versions and that didn't call any rebuild of scipy. It may be quite useful for playing around with versions of a certain package, not invoking rebuild of the whole project, isn't it?
