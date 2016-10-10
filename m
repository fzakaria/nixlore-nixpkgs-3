From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 7.11.1 -> 7.12
Date: Mon, 10 Oct 2016 16:13:26 +0000
Message-ID: <19416.c252668004@nixpkgs.nixlore.dev>
In-Reply-To: <19416@nixpkgs.nixlore.dev>
References: <19416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19416#issuecomment-252668004
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke the darwin build.

```
i387-tdep.c:1291:3: warning: format string is not a string literal [-Wformat-nonliteral]
  gdb_assert (tdep->num_xmm_regs > 0);
  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
./common/gdb_assert.h:35:6: note: expanded from macro 'gdb_assert'
           (gdb_assert_fail (#expr, __FILE__, __LINE__, FUNCTION_NAME), 0)))
            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
./common/gdb_assert.h:41:31: note: expanded from macro 'gdb_assert_fail'
  internal_error (file, line, _("%s: Assertion `%s' failed."),                \
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
./common/gdb_locale.h:28:20: note: expanded from macro '_'
# define _(String) gettext (String)
                   ^~~~~~~~~~~~~~~~
i387-tdep.c:1526:10: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
                              _("invalid i387 regclass"));
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~
./common/gdb_locale.h:28:20: note: expanded from macro '_'
# define _(String) gettext (String)
                   ^~~~~~~~~~~~~~~~
i387-tdep.c:1629:10: error: format string is not a string literal (potentially insecure) [-Werror,-Wformat-security]
                              _("invalid i387 regclass"));
                              ^~~~~~~~~~~~~~~~~~~~~~~~~~
./common/gdb_locale.h:28:20: note: expanded from macro '_'
# define _(String) gettext (String)
                   ^~~~~~~~~~~~~~~~
256 warnings and 4 errors generated.
make[2]: *** [Makefile:1135: i387-tdep.o] Error 1
make[2]: Leaving directory '/private/var/tmp/nix-build-gdb-7.12.drv-0/gdb-7.12/gdb'
make[1]: *** [Makefile:8554: all-gdb] Error 2
make[1]: Leaving directory '/private/var/tmp/nix-build-gdb-7.12.drv-0/gdb-7.12'
make: *** [Makefile:879: all] Error 2
builder for /nix/store/84940xgvzpz55cc9s602pachzdjdnn4s-gdb-7.12.drv failed with exit code 2
```
