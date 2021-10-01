From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dconf: Allow creating custom databases
Date: Fri, 01 Oct 2021 04:56:33 +0000
Message-ID: <54150.c931897717@nixpkgs.nixlore.dev>
In-Reply-To: <54150@nixpkgs.nixlore.dev>
References: <54150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54150#issuecomment-931897717
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using the formats.ini gets us close to making keyfiles (imo its fine like this afaik but we need to add `''` manually)
```nix
  settings = {
    "org/gnome/settings-daemon/plugins/power" = {
      sleep-inactive-ac-type = "'nothing'";
    };
  };
```
```
[org/gnome/settings-daemon/plugins/power]
sleep-inactive-ac-type='nothing'
```
`nix-build -E "with import <nixpkgs> {}; callPackage ./genfile.nix {}"`
```nix
{ lib, stdenv, formats }:

let 
  settings = {
    "org/gnome/settings-daemon/plugins/power" = {
      sleep-inactive-ac-type = "'nothing'";
    };
  };
  settingsFormat = formats.ini { };
  configFile = settingsFormat.generate "custom.conf" settings;
in

stdenv.mkDerivation rec {
  pname = "something";
  version = "0.0.1";
  src = configFile;
  dontUnpack = true;
  installPhase = ''
  cp ${src} $out
  '';
}
```
