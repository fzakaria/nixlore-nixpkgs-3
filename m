From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service request: Signal DBus Service
Date: Mon, 28 Oct 2019 01:54:08 +0000
Message-ID: <62102.c546761980@nixpkgs.nixlore.dev>
In-Reply-To: <62102@nixpkgs.nixlore.dev>
References: <62102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62102#issuecomment-546761980
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following derivation, 
```
{ config, pkgs, lib, ... }:
let
  signal-cli = pkgs.signal-cli.overrideAttrs (attrs: {
    buildInputs = with pkgs; [ makeWrapper libmatthew_java ];
    installPhase = ''
      mkdir -p $out/bin
      cp -r lib $out/lib
      cp bin/signal-cli $out/bin/signal-cli
      export JAVA_OPTS='-Djava.library.path ${lib.makeBinPath [ pkgs.libmatthew_java ]}'
      wrapProgram $out/bin/signal-cli \
        --prefix PATH : ${lib.makeBinPath [ pkgs.jre_headless ]} \
        --set JAVA_HOME ${pkgs.jre_headless}
    '';
  });
in {
  environment.systemPackages = [ signal-cli ]
    ++ (with pkgs; [ qrencode shared-mime-info signal-desktop ]);
}
```
…but it fails with 
```
Error: Could not find or load main class .nix.store.h763fyxacqas0xc40b1i08dxq0dy9c07-libmatthew-java-0.8.bin
```
