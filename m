From: "countoren" <countoren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vim: Configurable.nix fails with 'gdk/gdkx.h' file not found
Date: Tue, 22 Oct 2019 12:56:23 +0000
Message-ID: <47452.c544948532@nixpkgs.nixlore.dev>
In-Reply-To: <47452@nixpkgs.nixlore.dev>
References: <47452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47452#issuecomment-544948532
X-GitHub-Login: countoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Darwin(MacOS 10.15) I was not able to compile a vim from vim/configurable but for what I was looking for (compile it with python and Lua support) I was able to compile from vim/default.nix
this is what worked for me:
```nix
let 
  pkgs = import <nixpkgs>{};
  vim = import <nixpkgs/pkgs/applications/editors/vim>;
  customVim = (pkgs.callPackage vim {
    inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa Carbon;
  }).overrideDerivation (self : {
    buildInputs = self.buildInputs ++ [ pkgs.python37 ];
    configureFlags = self.configureFlags ++
    [
      #python support
      "--enable-python3interp=yes"
      "--with-python3-config-dir=${pkgs.python37}/lib"
      "--with-python3-command=python3.7"

      #lua support
      "--with-lua-prefix=${pkgs.lua}"
      "--enable-luainterp"
    ];
  });
in customVim
```
