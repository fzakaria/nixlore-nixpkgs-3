From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages update: asn1ate and asn2quickder
Date: Tue, 23 Jan 2018 07:47:17 +0000
Message-ID: <34161.rc163164109@nixpkgs.nixlore.dev>
In-Reply-To: <34161.rc163092322@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev> <34161.rc163092322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161#discussion_r163164109
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/asn2quickder/default.nix b/pkgs/development/tools/asn2quickder/default.nix
> @@ -1,30 +1,22 @@
> -{ stdenv, fetchFromGitHub, python2Packages, makeWrapper }:
> +{ stdenv, fetchFromGitHub, python2Packages, makeWrapper, cmake }:
>  
> -stdenv.mkDerivation rec {
> +python2Packages.buildPythonPackage rec {

```
{ stdenv, buildPythonApplication, fetchFromGitHub, makeWrapper, cmake, pytestrunner, pytest, six, pyparsing }:

buildPythonApplication rec {
  pname = "asn2quickder";
  version = "1.2-5";

  src = fetchFromGitHub {
    sha256 = "0qwd3c0q7j8d22frqxrgqjnji36slnm8c2px6iyrvpd85xamza44";
    rev = "version-${version}";
    owner = "vanrein";
    repo = "quick-der";
  };

  buildInputs = [ makeWrapper cmake
    pytestrunner pytest six
  ];

  propagatedBuildInputs = [ pyparsing ];

  meta = with stdenv.lib; {
    description = "An ASN.1 compiler with a backend for Quick DER";
    homepage = https://github.com/vanrein/asn2quickder;
    license = licenses.bsd3;
    platforms = platforms.linux;
    maintainers = with maintainers; [ leenaars ];
  };
}
```
By the way, some of those dependencies are `nativeBuildInputs`.
