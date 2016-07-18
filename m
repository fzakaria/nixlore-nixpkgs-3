From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hfsevents: fix build
Date: Mon, 18 Jul 2016 16:55:13 +0000
Message-ID: <17046.c233389165@nixpkgs.nixlore.dev>
In-Reply-To: <17046@nixpkgs.nixlore.dev>
References: <17046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17046#issuecomment-233389165
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/cabal2nix/commit/aece559a12e63756680aa3d9869fb3a19f6f5596 generates the following output now:

```
$ cabal2nix --system=x86_64-linux cabal://hfsevents
{ mkDerivation, base, bytestring, cereal, Cocoa, CoreServices, mtl
, stdenv, text
}:
mkDerivation {
  pname = "hfsevents";
  version = "0.1.6";
  sha256 = "019zbnvfd866ch49gax0c1c93zv92142saim1hrgypz5lprz7hvl";
  libraryHaskellDepends = [ base bytestring cereal mtl text ];
  librarySystemDepends = [ Cocoa ];
  libraryToolDepends = [ CoreServices ];
  homepage = "http://github.com/luite/hfsevents";
  description = "File/folder watching for OS X";
  license = stdenv.lib.licenses.bsd3;
  platforms = [ "x86_64-darwin" ];
}
```

Is that correct for building on Darwin?
