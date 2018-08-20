From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.6-jupyter-1.0.0 fails to install on Mac
Date: Mon, 20 Aug 2018 23:44:54 +0000
Message-ID: <38840.c414499856@nixpkgs.nixlore.dev>
In-Reply-To: <38840@nixpkgs.nixlore.dev>
References: <38840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38840#issuecomment-414499856
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
with import <nixpkgs> {};

let
  py = pkgs.python36;
in

stdenv.mkDerivation rec {
  name = "python-env";

  buildInputs = let
    py = pkgs.python36;
  in [
    py
    py.pkgs.matplotlib
    py.pkgs.pandas
    py.pkgs.numpy
    py.pkgs.jupyter
  ];

  shellHook = ''
  echo "using python: ${py.name}"
  '';

}
```
results in this, very surprisingly. Why is there `Python 2.7.15` being referenced here?!
```gcc
./media/tools/constrained_network_server/cns_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/lcb5fjx5qind424zfx8adrd3f1rn5xar-python-2.7.15/bin/python"
./media/tools/constrained_network_server/traffic_control_test.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/lcb5fjx5qind424zfx8adrd3f1rn5xar-python-2.7.15/bin/python"
substitute(): ERROR: file 'src/3rdparty/chromium/sandbox/mac/bootstrap_sandbox.cc' does not exist
builder for '/nix/store/0893a2hk75hlkxl7x2ahr8z2nck9hmy3-qtwebengine-5.11.1.drv' failed with exit code 1


cannot build derivation '/nix/store/lpams3rakqnb99g31xbl4mcmk2gl02j7-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m0pm0zs5n740ba8x4k4l8hshl7z2habc-python3.6-qtconsole-4.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/giwyjisjzwlsnxn1fclm5431p8ilpks9-python3.6-jupyter-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/giwyjisjzwlsnxn1fclm5431p8ilpks9-python3.6-jupyter-1.0.0.drv' failed
```
