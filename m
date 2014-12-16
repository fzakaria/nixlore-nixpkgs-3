From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups 1.7.5 cannot print due to incompatible configuration
Date: Tue, 16 Dec 2014 14:01:37 +0000
Message-ID: <5350.c67163053@nixpkgs.nixlore.dev>
In-Reply-To: <5350@nixpkgs.nixlore.dev>
References: <5350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5350#issuecomment-67163053
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy cups' default.nix to tmp.nix, modify it, and replace `inherit (pkgs) cups;` in the NixOS module with

```
  cups = pkgs.callPackage ../../../../pkgs/misc/cups/tmp.nix { libusb = pkgs.libusb1; };
```
