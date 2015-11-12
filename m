From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libssh2: fix shared library build under mingw
Date: Thu, 12 Nov 2015 15:33:36 +0000
Message-ID: <10987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10987
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes the mingw cross build (and possibly also other cross builds) of libssh2. The `windows.mingw_w64` libs are really necessary on the mingw target: without them, libtool silently builds a static library instead of a shared one because it cannot identify the dll import library for one of the built-in dlls on windows.

Tested with:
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
    buildInputs = [ libssh2.crossDrv ];
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10987
base-commit: 95396d9dbbe9c52968bacf3821eccaead6081ec8
