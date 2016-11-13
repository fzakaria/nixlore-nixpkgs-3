From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include the force_bind package
Date: Sun, 13 Nov 2016 11:52:31 +0000
Message-ID: <20306.c260181513@nixpkgs.nixlore.dev>
In-Reply-To: <20306@nixpkgs.nixlore.dev>
References: <20306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20306#issuecomment-260181513
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm? didn't test though
```
let
  pkgs = import <nixpkgs> {};
in pkgs.stdenv.mkDerivation {
  name = "force_bind";
  src = pkgs.fetchgit {
    url = "git://github.com/meebey/force_bind.git";
    rev = "2500b54fd8537bc063739a59344b76957dba1c6f";
    sha256 = "06ps39w2ni8c6byf2g5adh9s08dx9c4pvdzmzrglsr2ywf1anc35";
  };

  postPatch = ''
    patchShebangs .
  '';

  makeFlags = "DESTDIR=$(out)";
}
```
