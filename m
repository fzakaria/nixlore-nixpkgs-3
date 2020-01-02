From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.scipy fails to build
Date: Thu, 02 Jan 2020 08:31:26 +0000
Message-ID: <76499.c570144109@nixpkgs.nixlore.dev>
In-Reply-To: <76499@nixpkgs.nixlore.dev>
References: <76499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76499#issuecomment-570144109
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still running into this issue, (and ran a nixos-channel update yesterday + I'm on 19.09):
https://gist.github.com/chrissound/6a4a399fdb8d662f3b9c87aa06d01c14
:
```
...
........................................................................ [ 63%]
........................................................................ [ 63%]
........................................................................ [ 63%]
........................................................................ [ 63%]
........................................................................ [ 63%]
........................................................................ [ 63%]
........................................................................ [ 63%]
builder for '/nix/store/q8i28gzh0yjsbiv7hkr0kxkl1pmbgx11-python3.5-SQLAlchemy-1.3.6.drv' failed with exit code 1
cannot build derivation '/nix/store/3yb2hbsrpjm7zrdlz4r0806l184xiy6g-python3.5-sphinx-1.8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ii6s7blsc6qchv18gil9zlw9w0ivy7dd-python3.5-joblib-0.13.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/09kk6lzfn3akbwyb5p5blfyv4hl5g5kp-python3.5-scikit-learn-0.21.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/09kk6lzfn3akbwyb5p5blfyv4hl5g5kp-python3.5-scikit-learn-0.21.2.drv', '/nix/store/pw951khna7hwav8rs1wcchwrnccx6pfz-python3.5-scipy-1.3.1.drv' failed
```
I've also narrowed it somewhat down to:
```
let
  pkgs = import <nixpkgs> {};
in
  pkgs.mkShell {
    name = "simpleEnv";
    buildInputs = with pkgs; [
      python35Packages.scikitlearn
      python35Packages.scipy
    ];
   shellHook = ''
      '';
  }
```
```
nixos-version
19.09.1693.eab4ee0c27c (Loris)
```
Seems to be the same error reported here: https://bugs.gentoo.org/691452
