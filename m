From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: fix incorrect sha256 in Darwin build
Date: Wed, 07 Aug 2019 08:56:56 +0000
Message-ID: <66216.c519007682@nixpkgs.nixlore.dev>
In-Reply-To: <66216@nixpkgs.nixlore.dev>
References: <66216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66216#issuecomment-519007682
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gazally I tested it with `nix-build -A arduino . --show-trace` on Darwin. It reports:

```
error: while evaluating the attribute 'arduino_dist_src' of the derivation 'arduino-1.8.5' at /Users/jakob/Repos/NixOS/nixpkgs/pkgs/development/arduino/arduino-core/default.nix:62:3:
while evaluating the attribute 'outputHash' of the derivation 'arduino-1.8.5-.tar.xz' at /Users/jakob/Repos/NixOS/nixpkgs/pkgs/build-support/fetchurl/default.nix:119:3:
fetchurl requires a hash for fixed-output derivation: http://downloads.arduino.cc/arduino-1.8.5-.tar.xz
```
