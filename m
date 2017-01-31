From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-protobuf: enable python3 and enable py3 tests
Date: Tue, 31 Jan 2017 12:07:33 +0000
Message-ID: <22061.rc98653003@nixpkgs.nixlore.dev>
In-Reply-To: <22061.patch.094ac2d9b1d3@nixpkgs.nixlore.dev>
References: <22061@nixpkgs.nixlore.dev> <22061.patch.094ac2d9b1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22061#discussion_r98653003
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf.nix b/pkgs/development/python-modules/protobuf.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, python, buildPythonPackage
> +, protobuf, google_apputils
> +, disabled, doCheck ? true }:

Maybe
```
{ stdenv, python, buildPythonPackage, google_apputils }:

{ protobuf, ... } @attrs:

buildPythonPackage rec {  } // attrs

---

buildProtobufPackage = callPackage .. {}
```
I think that is more flexible since then one can override `buildProtobufPackage` as if they were overriding `buildPythonPackage`.
