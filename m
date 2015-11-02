From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssl: cross build improvement
Date: Mon, 02 Nov 2015 09:21:24 +0000
Message-ID: <10790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10790
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the mingw (and possibly also other) cross-builds of openssl. Tested with the nix shell script below. Upstream patch taken from https://rt.openssl.org/Ticket/Display.html?id=2558

Possibly the mingw openssl cross build could be added to the release test matrix?
https://github.com/NixOS/nixpkgs/blob/4232f5d219/pkgs/top-level/release-cross.nix#L142
https://github.com/NixOS/nixpkgs/blob/4232f5d219/pkgs/top-level/release-cross.nix#L163
```
with import <nixpkgs> {
  crossSystem = {
    config = "i686-w64-mingw32";
    arch = "i686";
    libc = "msvcrt";
    platform = { };
    openssl.system = "mingw";
  };
};
{
  my-env = stdenv.mkDerivation {
    name = "my-env";
    buildInputs = [ openssl.crossDrv ];
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10790
base-commit: 21954ec1818b0963c85cd250720c54fc70a9bfe7
