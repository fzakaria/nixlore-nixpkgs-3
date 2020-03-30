From: "joonazan" <joonazan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to package bluepy
Date: Mon, 30 Mar 2020 14:39:25 +0000
Message-ID: <81330.c606040369@nixpkgs.nixlore.dev>
In-Reply-To: <81330@nixpkgs.nixlore.dev>
References: <81330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81330#issuecomment-606040369
X-GitHub-Login: joonazan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
with import <nixpkgs> {};

let
bluepy = python37.pkgs.buildPythonPackage rec {
  pname = "bluepy";
  version = "1.3.0";

  src = python37.pkgs.fetchPypi {
    inherit pname version;
    sha256 = "1v0wjy1rz0rbwghr1z3xhdm06lqn9iig6vr5j2wmymh3w6pysw9a";
  };

  buildInputs = [ glib.dev pkgconfig ];
  nativeBuildInputs = [ glib.dev pkgconfig ];
  #propagatedBuildInputs = [ pkgs.pkgconfig ];

  # run tests?
  doCheck = false;

  meta = with stdenv.lib; {
    description = "Python module for interfacing with BLE devices through Bluez";
    homepage = https://github.com/IanHarvey/bluepy;
    #license = licenses.gplv2;
  };
};
in stdenv.mkDerivation {
  name = "position-sensor-dev-env";
  buildInputs = [
    # for receiving BLE
    (python37.withPackages (ps: [bluepy]))
  ];
}
```
This works for me.
