From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: beaker browser
Date: Mon, 01 Apr 2019 18:16:58 +0000
Message-ID: <38037.c478687733@nixpkgs.nixlore.dev>
In-Reply-To: <38037@nixpkgs.nixlore.dev>
References: <38037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38037#issuecomment-478687733
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be probably better to build beaker with electron, but [I use](https://github.com/kamilchm/.nixpkgs/commit/4e768a077a88a12cf7e8007ba671177e4c4ab48b) `appimageTools` to have beaker in nix:
```
{ stdenv, appimageTools, fetchurl }:
appimageTools.wrapType2 {
  name = "beakerbrowser";
  src = fetchurl {
    url = "https://github.com/beakerbrowser/beaker/releases/download/0.8.7/Beaker.Browser.0.8.7.AppImage";
    sha256 = "0x29ysnqjf7f0s6kgqkm5wmc4d3zp2gfbg0qh78qgl4phyhfzgfr";
  };
}

```
