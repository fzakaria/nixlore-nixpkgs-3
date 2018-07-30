From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Assumed value of MB_LEN_MAX wrong with clang
Date: Mon, 30 Jul 2018 09:11:58 +0000
Message-ID: <26334.c408798815@nixpkgs.nixlore.dev>
In-Reply-To: <26334@nixpkgs.nixlore.dev>
References: <26334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26334#issuecomment-408798815
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow I used to bypass this problem but now I'm hitting it too.
The only reason LLVM's `compiler-rt` includes `stdlib.h` is to access `abort`.

**EDIT**: this fails:
```sh
echo -e '#include <limits.h>\n#include <stdlib.h>' |\
nix-shell -E 'with import <nixpkgs> {}; clangStdenv.mkDerivation { name = "name"; }' \
    --run 'clang -ffreestanding -x c -'
```
This works (presumably by lacking some include paths):
```sh
echo -e '#include <limits.h>\n#include <stdlib.h>' |\
nix run nixpkgs.clang \
    -c clang -ffreestanding -x c -
```
**EDIT2**: so this works! (I had `env hardeningDisable=all` before but it does nothing now?)
```sh
echo -e '#include <limits.h>\n#include <stdlib.h>' |\
nix-shell -E 'with import <nixpkgs> {}; clangStdenv.mkDerivation { name = "name"; }' \
    --run 'env -u NIX_HARDENING_ENABLE clang -ffreestanding -x c -'
```
**EDIT3**: presumably the correct way to do it (in the derivation expression):
```sh
echo -e '#include <limits.h>\n#include <stdlib.h>' |\
nix-shell -E 'with import <nixpkgs> {}; clangStdenv.mkDerivation { name = "name"; hardeningDisable = [ "all" ]; }' \
    --run 'clang -ffreestanding -x c -'
```
