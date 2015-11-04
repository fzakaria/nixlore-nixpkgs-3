From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bzip2: fix cross build on mingw by using autoconf patch
Date: Wed, 04 Nov 2015 10:35:57 +0000
Message-ID: <10820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10820
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also removes most of the sed script fixes for the cross builds: autoconf knows the right tools, and also knows not to run the tests. Tested with:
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
    buildInputs = [ bzip2.crossDrv ];
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10820
base-commit: ce4657b769de0292149c3320a17d0f5c90243163
