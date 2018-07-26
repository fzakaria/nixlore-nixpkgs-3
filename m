From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kicad fails to build
Date: Thu, 26 Jul 2018 16:02:03 +0000
Message-ID: <44087.c408148001@nixpkgs.nixlore.dev>
In-Reply-To: <44087@nixpkgs.nixlore.dev>
References: <44087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44087#issuecomment-408148001
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:
I have build kicad from  `90c01001396` one commit before  `cmake` was upgraded. Works fine.
OpenGL features also work fine.

One can fix that with an overlay, create a file `.config/nixpkgs/overlays.nix`:
```
[
  self: super:
  rec {
      kicad407 = super.kicad.override {
        cmake = super.cmake.override {majorVersion = "3.10"; };
      };
  }
]
```
Then install with `nix-env -iA nixos.kicad407`.
