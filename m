From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Sun, 18 Aug 2019 20:35:37 +0000
Message-ID: <66762.c522353266@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-522353266
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
with import <nixpkgs> {};
let
  newPackage = stdenv.mkDerivation {
    name = python3.name;
    buildCommand = ''
      mkdir $out
      cp -r ${python3}/* $out/
      chmod +w -R $out
      find $out | grep -e test -e tkinter -e idle | xargs rm -rf
      find $out -type f | xargs sed -i "s|${python3}|$out|g"
      find $out -type l | grep -v -e "include/python" | while read link; do
        ln -sf $(readlink -f $link | sed "s|${python3}|$out|g") $link
      done
      unlink $out/include/python3.7
      ln -sf $out/include/python3.7m $out/include/python3.7
    '';
  };
in newPackage
```
This saves 17Mb, pretty same space saving as current PR, without python rebuild.
