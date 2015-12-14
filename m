From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: can't install mu
Date: Mon, 14 Dec 2015 23:58:32 +0000
Message-ID: <11723.c164598696@nixpkgs.nixlore.dev>
In-Reply-To: <11723@nixpkgs.nixlore.dev>
References: <11723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11723#issuecomment-164598696
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same thing with NixOS/nix@32ea8a9:

```
make[3]: Entering directory '/private/var/folders/0_/ldrvd84j5b712wbnfrg7z_700000gn/T/nix-build-mu-0.9.13.drv-0/mu-0.9.13/mu4e'
  MAKEINFO mu4e.info
mu4e.texi:55: warning: undefined flag: mu-version.
cd .. && /nix/store/1qh7l7vb89hfgmai1c0fjh2r50fgyjrx-bash-4.3-p42/bin/bash ./config.status mu4e/mu4e-meta.el
config.status: creating mu4e/mu4e-meta.el
if test "emacs" != "no"; then \
  am__dir=. am__subdir_includes=''; \
  case mu4e-actions.elc in */*) \
    am__dir=`echo 'mu4e-actions.elc' | sed 's,/[^/]*$,,'`; \
    am__subdir_includes="-L $am__dir -L ./$am__dir"; \
  esac; \
  test -d "$am__dir" || /nix/store/cgyn13df4j2s8aksv8miaz0yimvldmnk-coreutils-8.24/bin/mkdir -p "$am__dir" || exit 1; \
  emacs --batch \
      \
    $am__subdir_includes -L . -L . \
    --eval "(defun byte-compile-dest-file (f) \"mu4e-actions.elc\")" \
    --eval "(unless (byte-compile-file \"mu4e-actions.el\") (kill-emacs 1))"; \
else :; fi
Cannot create temporary name for prefix: Bad file descriptor, mu4e-actions.elc
Makefile:631: recipe for target 'mu4e-actions.elc' failed
make[3]: *** [mu4e-actions.elc] Error 255
make[3]: Leaving directory '/private/var/folders/0_/ldrvd84j5b712wbnfrg7z_700000gn/T/nix-build-mu-0.9.13.drv-0/mu-0.9.13/mu4e'
Makefile:704: recipe for target 'all-recursive' failed
make[2]: *** [all-recursive] Error 1
make[2]: Leaving directory '/private/var/folders/0_/ldrvd84j5b712wbnfrg7z_700000gn/T/nix-build-mu-0.9.13.drv-0/mu-0.9.13/mu4e'
Makefile:494: recipe for target 'all-recursive' failed
```

Calling it a night. Hopefully I can get `mu` installed via Nix tomorrow!
