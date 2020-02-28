From: "denibertovic" <denibertovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to package bluepy
Date: Fri, 28 Feb 2020 22:42:47 +0000
Message-ID: <81330.c592762999@nixpkgs.nixlore.dev>
In-Reply-To: <81330@nixpkgs.nixlore.dev>
References: <81330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81330#issuecomment-592762999
X-GitHub-Login: denibertovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far this is what I got:

```
{ stdenv, fetchPypi, buildPythonPackage, glib, pkgconfig }:

buildPythonPackage rec {
  pname = "bluepy";
  version = "1.3.0";

  src = fetchPypi {
    inherit pname version;
    sha256 = "1v0wjy1rz0rbwghr1z3xhdm06lqn9iig6vr5j2wmymh3w6pysw9a";
  };

  buildInputs = [ glib.dev pkgconfig ];
  nativeBuildInputs = [ glib.dev pkgconfig ];
  propagatedBuildInputs = [ pkgconfig ];

  # run tests?
  doCheck = false;

  meta = with stdenv.lib; {
    description = "Python module for interfacing with BLE devices through Bluez";
    homepage = https://github.com/IanHarvey/bluepy;
    license = licenses.gplv2;
  };
}
```

But it doesn't build because it can't find pkg-config or glib.h .
