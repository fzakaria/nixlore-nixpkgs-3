From: "kkettinger" <kkettinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.wrappers: `security-wrapper` on `armv7l-linux` links dynamically against nonexistent `/usr/lib/ld.so.1`, breaking `login`, `sshd`, `sudo`, `su`, `passwd`
Date: Wed, 23 Dec 2026 20:42:47 +0000
Message-ID: <606625.c8008132050@nixpkgs.nixlore.dev>
In-Reply-To: <606625@nixpkgs.nixlore.dev>
References: <606625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606625#issuecomment-8008132050
X-GitHub-Login: kkettinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223204247.e0mt5aOZKuK329BANDFkZ0jYX6rpr_rblq9I_6YqwfM@z>

Note: The issue was found by Gemini Neon and was reproducable on my Toradex Apalis iMX6 module / Ixora Board. Here a workaround (also from Neon) which replaces the `-static-pie` with `-static` and fixes the issue on my board:
```nix
nixpkgs.overlays = [
  (final: prev: {
    pkgsStatic = prev.pkgsStatic.extend (
      sFinal: sPrev: {
        stdenv = sPrev.stdenv // {
          mkDerivation =
            args:
            let
              drv = sPrev.stdenv.mkDerivation args;
            in
            if lib.hasPrefix "security-wrapper-" (drv.name or "") then
              drv.overrideAttrs (old: {
                installPhase = builtins.replaceStrings [ ''"-static-pie"'' ] [ ''"-static"'' ] old.installPhase;
              })
            else
              drv;
        };
      }
    );
  })
];
```
