From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mariadb failing on darwin
Date: Wed, 03 Jun 2015 14:23:47 +0000
Message-ID: <8155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8155
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See http://hydra.nixos.org/build/22680121/nixlog/2

```
/nix/store/bjfqgngq93l9gabrjcy1sp16279inr27-clang-wrapper-3.6.1/bin/clang++
  doesn't support -std=c++11 or -std=c++0x, you need one that does.
```

The error message is a bit misleading. Turns out the error is due to `NIX_CFLAGS_COMPILE = "-Wno-error=cpp";` and this error in the cmake build log `error: unknown warning option '-Werror=cpp' [-Werror,-Wunknown-warning-option]`.

Setting `NIX_CFLAGS_COMPILE` to the empty string allows the build to proceed, but it fails later for reasons I don't understand:

```
...
/nix/store/kwpryad4dbp6z7ldssb1p1yc0skzz34k-cctools-port-862/bin/ranlib: file: libgroonga.a(mrb_type.c.o) has no symbols
/nix/store/kwpryad4dbp6z7ldssb1p1yc0skzz34k-cctools-port-862/bin/ranlib: file: libgroonga.a(mrb_variable_size_column.c.o) has no symbols
/nix/store/kwpryad4dbp6z7ldssb1p1yc0skzz34k-cctools-port-862/bin/ranlib: file: libgroonga.a(mrb_void.c.o) has no symbols
/nix/store/kwpryad4dbp6z7ldssb1p1yc0skzz34k-cctools-port-862/bin/ranlib: file: libgroonga.a(mrb_writer.c.o) has no symbols
[ 10%] Built target libgroonga
Makefile:146: recipe for target 'all' failed
make: *** [all] Error 2
```

libgroonga was the last target to build (apparently successfully), but no error message beyond that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8155
