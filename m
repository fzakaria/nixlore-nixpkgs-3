From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bash build failure on 15.09
Date: Fri, 28 Aug 2015 22:48:07 +0000
Message-ID: <9504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9504
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During `nix-shell` invocation:

```
make[1]: Leaving directory `/tmp/nix-build-bash-4.3-p39.drv-0/bash-4.3/lib/malloc'
building bash
rm -f bash
gcc -L./builtins -L./lib/readline -L./lib/readline -L./lib/glob -L./lib/tilde -L./lib/malloc -L./lib/sh  -rdynamic  -g -O2 -o bash shell.o eval.o y.tab.o general.o make_cmd.o print_cmd.o  dispose_cmd.o execute_cmd.o variables.o copy_cmd.o error.o expr.o flags.o jobs.o subst.o hashcmd.o hashlib.o mailcheck.o trap.o input.o unwind_prot.o pathexp.o sig.o test.o version.o alias.o array.o arrayfunc.o assoc.o braces.o bracecomp.o bashhist.o bashline.o  list.o stringlib.o locale.o findcmd.o redir.o pcomplete.o pcomplib.o syntax.o xmalloc.o  -lbuiltins -lglob -lsh  -lhistory  -ltilde -lmalloc    -ldl 
ls -l bash
-rwxr-xr-x 1 nixbld nixbld 2786742 Aug 28 22:38 bash
size bash
   text    data     bss     dec     hex filename
 713871   13440   18248  745559   b6057 bash
building bashbug
building .made
installing
install flags: install SHELL=/nix/store/k0vqprjmxybr7clvfljk13zsdjwklcch-bootstrap-tools/bin/sh    
building .build

          ***********************************************************
          *                                                         *
          * GNU bash, version 4.3.39(1)-release (x86_64-unknown-linux-gnu)
          *                                                         *
          ***********************************************************

building y.tab.h
building installdirs
mkdir -p -- /nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/share/doc/bash
mkdir: cannot create directory '/nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/share/doc': Permission denied
make: *** [installdirs] Error 1
builder for ‘/nix/store/d0s90931blfav7f9v3kz1443jiaszc8w-bash-4.3-p39.drv’ failed with exit code 2
error: build of ‘/nix/store/d0s90931blfav7f9v3kz1443jiaszc8w-bash-4.3-p39.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9504
