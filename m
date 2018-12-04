From: "sean-bennett112" <sean-bennett112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Credstash not runnable as an application
Date: Tue, 04 Dec 2018 18:52:27 +0000
Message-ID: <47751.c444214144@nixpkgs.nixlore.dev>
In-Reply-To: <47751@nixpkgs.nixlore.dev>
References: <47751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47751#issuecomment-444214144
X-GitHub-Login: sean-bennett112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivanbrennan

It looks like I'm able to solve this with the following changes:

- set `dontWrapPythonPrograms = true;`
- replace `buildPythonPackage` with `buildPythonApplication`

Here's a minimal nix shell with that working, can you say whether it works for you?

`shell.nix` snippet:
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

let
  my_credstash = callPackage ./credstash.nix {
    inherit python3;
  };
in
stdenv.mkDerivation {
  name = "credstash-test";
  buildInputs = my_credstash;
}
```
`credstash.nix`:
```
{ stdenv, python3 }:

with python3.pkgs;

buildPythonApplication rec {
  pname = "credstash";
  version = "1.15.0";

  src = fetchPypi {
    inherit pname version;
    sha256 = "814560f99ae2409e2c6d906d878f9dadada5d1d0a950aafb6b2c0d535291bdfb";
  };

  nativeBuildInputs = [ nose ];

  propagatedBuildInputs = [ cryptography boto3 pyyaml docutils ];

  # No tests in archive
  doCheck = false;

  # Wrapping credstash causes errors
  dontWrapPythonPrograms = true;

  meta = with stdenv.lib; {
    description = "A utility for managing secrets in the cloud using AWS KMS and DynamoDB";
    homepage = https://github.com/LuminalOSS/credstash;
    license = licenses.asl20;
  };
}
```
One question about this is how to upstream. I don't know enough about the Python nix machinery to know whether switching `buildPythonPackage` with `buildPythonApplication` will break things, since `credstash` is both a python module as well as a CLI application.
