From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Arduino: binaries installed through Boards Manager fail to run
Date: Wed, 05 Feb 2020 17:51:17 +0000
Message-ID: <73965.c582530178@nixpkgs.nixlore.dev>
In-Reply-To: <73965@nixpkgs.nixlore.dev>
References: <73965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73965#issuecomment-582530178
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a simple package that puts arduino in an FHSEnv. It could probably be adapted into something in-tree eventually
```nix
with import <nixpkgs> { };
let
  unwrappedArduino = pkgs.arduino;
  in buildFHSUserEnv {
    name = "arduino";
    passthru = { inherit (unwrappedArduino) pname version meta; };
    targetPkgs = pkgs: with pkgs; [
      unwrappedArduino
      zlib
      (python3.withPackages (p: with p; [ pyserial ]))
    ];
    extraInstallCommands = ''
      mkdir -p $out/share/applications
      cp ${unwrappedArduino}/share/applications/arduino.desktop $out/share/applications/arduino.desktop
      substituteInPlace $out/share/applications/arduino.desktop \
          --replace ${unwrappedArduino}/bin/arduino $out/bin/arduino
    '';
    runScript = "arduino";
  }
```
