From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add predictable-interface-names.nix
Date: Sun, 28 Jan 2018 14:07:36 +0000
Message-ID: <34305.c361065579@nixpkgs.nixlore.dev>
In-Reply-To: <34305@nixpkgs.nixlore.dev>
References: <34305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34305#issuecomment-361065579
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my attempt at adding this test to `release-small.nix` as suggested.
My file evaluates as an attrset whose values are the actual tests like the chromium test.
Yet, when I try to build `release-small.nix` I get this error:
```
nix-build --no-out-link nixos/release-small.nix --show-trace
error: while evaluating ‘hydraJob’ at /home/symphorien/src/nixpkgs/lib/customisation.nix:167:14, called from /home/symphorien/src/nixpkgs/nixos/release-small.nix:81:12:
while evaluating the attribute ‘drvPath’ at /home/symphorien/src/nixpkgs/lib/customisation.nix:184:13:
while evaluating the attribute ‘drvPath’ at /home/symphorien/src/nixpkgs/lib/customisation.nix:146:13:
while evaluating the attribute ‘constituents’ of the derivation ‘nixos-18.03pre56789.gfedcba’ at /home/symphorien/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:148:11:
while evaluating ‘collect’ at /home/symphorien/src/nixpkgs/lib/attrsets.nix:169:19, called from /home/symphorien/src/nixpkgs/nixos/release-small.nix:92:10:
while evaluating ‘concatMap’ at /home/symphorien/src/nixpkgs/lib/lists.nix:102:18, called from /home/symphorien/src/nixpkgs/lib/attrsets.nix:173:7:
while evaluating ‘collect’ at /home/symphorien/src/nixpkgs/lib/attrsets.nix:169:19, called from undefined position:
while evaluating ‘concatMap’ at /home/symphorien/src/nixpkgs/lib/lists.nix:102:18, called from /home/symphorien/src/nixpkgs/lib/attrsets.nix:173:7:
while evaluating ‘collect’ at /home/symphorien/src/nixpkgs/lib/attrsets.nix:169:19, called from undefined position:
while evaluating ‘concatMap’ at /home/symphorien/src/nixpkgs/lib/lists.nix:102:18, called from /home/symphorien/src/nixpkgs/lib/attrsets.nix:173:7:
while evaluating ‘collect’ at /home/symphorien/src/nixpkgs/lib/attrsets.nix:169:19, called from undefined position:
while evaluating ‘isDerivation’ at /home/symphorien/src/nixpkgs/lib/attrsets.nix:295:18, called from /home/symphorien/src/nixpkgs/lib/attrsets.nix:170:8:
while evaluating anonymous function at /home/symphorien/src/nixpkgs/nixos/release.nix:19:72, called from /home/symphorien/src/nixpkgs/lib/attrsets.nix:282:43:
while evaluating ‘hydraJob’ at /home/symphorien/src/nixpkgs/lib/customisation.nix:167:14, called from /home/symphorien/src/nixpkgs/nixos/release.nix:19:80:
while evaluating the attribute ‘meta’ at /home/symphorien/src/nixpkgs/lib/customisation.nix:172:24:
attribute ‘meta’ missing, at /home/symphorien/src/nixpkgs/lib/customisation.nix:172:10
```
I have no idea how to fix this so some help would be greatly appreciated :)
