From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkl: 2019.3 -> 2019.5
Date: Thu, 24 Oct 2019 20:33:21 +0000
Message-ID: <71476.c546090986@nixpkgs.nixlore.dev>
In-Reply-To: <71476@nixpkgs.nixlore.dev>
References: <71476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71476#issuecomment-546090986
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way I can reproduce this without a Mac?

Yes. This fails on linux too:
```nix
with import <nixpkgs> {};
  
stdenv.mkDerivation {
  name = "undmg-test";
  src = fetchurl {
    url = "https://registrationcenter-download.intel.com/akdlm/irc_nas/tec/15822/m_mkl_2019.5.281.dmg";
    sha256 = "014c91jzsvbhjpqafgzwvlzh7f8h2mbnmp4mk978xx838apsnxf9";
  };
  nativeBuildInputs = [ undmg ];
}
```
```
unpacking sources
unpacking source archive /nix/store/1jg2vljjzkykw5hil40idqrsfn8i3315-m_mkl_2019.5.281.dmg
/nix/store/rbbbb1lqrc1mx1m1qy2w3d5m3b5ygsg4-undmg-1.0.3/nix-support/setup-hook: line 2:   465 Segmentation fault      undmg < "$curSrc"
do not know how to unpack source archive /nix/store/1jg2vljjzkykw5hil40idqrsfn8i3315-m_mkl_2019.5.281.dmg
builder for '/nix/store/7ybah40ig46hsq15m3czymgh02bhsn5l-undmg-test.drv' failed with exit code 1
```
