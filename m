From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix is failing
Date: Fri, 24 Mar 2017 11:12:34 +0000
Message-ID: <24245.c288995543@nixpkgs.nixlore.dev>
In-Reply-To: <24245@nixpkgs.nixlore.dev>
References: <24245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24245#issuecomment-288995543
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I have just experienced another anomalie that might be related (?)

If I try to use `language-puppet_1_3_7` from hackage-packages.nix, it will work when using:
```
with import (fetchTarball https://github.com/NixOS/nixpkgs/archive/fff8cc79df5aa26e935f8ee30c06ef79368ad5dc.tar.gz) {};

let
  hpkgs = pkgs.haskellPackages;
  henv = hpkgs.ghcWithPackages (p: with p; [shake language-puppet_1_3_7 foldl]);
in
stdenv.mkDerivation {
  name = "build-env";
  buildInputs = [ henv puppet-env];
}
```
but when I use `fetchFromGitHub` instead  :
```
let
  _pkgs = import <nixpkgs> { };
  src = _pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo  = "nixpkgs";
    rev   = "fff8cc79df5aa26e935f8ee30c06ef79368ad5dc";
    sha256 = "0jlnx75zri3gblzxb0jibllqclki0ykwn8d9zsp5p8yzyvn70j44";
  };

  pkgs = import src { };
  hpkgs = pkgs.haskellPackages;
  henv = hpkgs.ghcWithPackages (p: with p; [shake language-puppet_1_3_7 foldl]);
in
pkgs.stdenv.mkDerivation {
  name = "build-env";
  buildInputs = [ henv];
}
```
then I goes forever doing
```
trying http://hackage.haskell.org/package/language-puppet-1.3.7.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:--  0:06:42 --:--:--     0^Cerror: interrupted by the user
```
The hackage link from the hackage web site is actually
http://hackage.haskell.org/package/language-puppet-1.3.7/language-puppet-1.3.7.tar.gz (and it does work)
If this is another bug I will open a new issue.
