From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch: build broken with gnupg 2.2.6 (18.03)
Date: Mon, 23 Apr 2018 12:43:42 +0000
Message-ID: <39124.c383561615@nixpkgs.nixlore.dev>
In-Reply-To: <39124@nixpkgs.nixlore.dev>
References: <39124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39124#issuecomment-383561615
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right, 18.03 still is broken, so the description should be updated and the issue reopened.

After cherry-picking the gpgme bump (f76c842), `gpgme` build complains with "undefined reference to gpgrt_strdup".
Bumping `libgpg-error` from `1.27` to `1.28` (380171c9f6247480a31d87f04a20e96b0a1154c9 and 7a77439b03ba2b0b1967b9f9b9c556719a9a25f4) would recompile systemd, which seems to have problems with the newer `libgpg-error` version:

```
In file included from ../src/basic/alloc-util.h:28:0,
                 from ../src/journal/journal-file.c:31:
../src/basic/macro.h:423:18: error: expected ‘)’ before ‘__attribute__’
 #define noreturn __attribute__((noreturn))
                  ^
In file included from /nix/store/7mlwcafccy3wbw2i0s3l1gb7jad9iq06-libgcrypt-1.8.2-dev/include/gcrypt.h:30:0,
                 from ../src/journal/journal-file.h:26,
                 from ../src/journal/journal-authenticate.h:25,
                 from ../src/journal/journal-file.c:36:
/nix/store/2zcy3dxkdjf546jwn33izwp8l3wc6dzk-libgpg-error-1.28-dev/include/gpg-error.h:1544:46: error: expected ‘,’ or ‘;’ before ‘)’ token
 void gpgrt_log_bug (const char *fmt, ...)    GPGRT_ATTR_NR_PRINTF(1,2);
                                              ^
In file included from ../src/basic/alloc-util.h:28:0,
                 from ../src/journal/journal-file.c:31:
../src/basic/macro.h:423:18: error: expected ‘)’ before ‘__attribute__’
 #define noreturn __attribute__((noreturn))
                  ^
In file included from /nix/store/7mlwcafccy3wbw2i0s3l1gb7jad9iq06-libgcrypt-1.8.2-dev/include/gcrypt.h:30:0,
                 from ../src/journal/journal-file.h:26,
                 from ../src/journal/journal-authenticate.h:25,
                 from ../src/journal/journal-file.c:36:
/nix/store/2zcy3dxkdjf546jwn33izwp8l3wc6dzk-libgpg-error-1.28-dev/include/gpg-error.h:1545:46: error: expected ‘,’ or ‘;’ before ‘)’ token
 void gpgrt_log_fatal (const char *fmt, ...)  GPGRT_ATTR_NR_PRINTF(1,2);
                                              ^
In file included from ../src/basic/alloc-util.h:28:0,
                 from ../src/journal/journal-file.c:31:
../src/basic/macro.h:423:18: error: expected ‘)’ before ‘__attribute__’
 #define noreturn __attribute__((noreturn))
                  ^
In file included from /nix/store/7mlwcafccy3wbw2i0s3l1gb7jad9iq06-libgcrypt-1.8.2-dev/include/gcrypt.h:30:0,
                 from ../src/journal/journal-file.h:26,
                 from ../src/journal/journal-authenticate.h:25,
                 from ../src/journal/journal-file.c:36:
/nix/store/2zcy3dxkdjf546jwn33izwp8l3wc6dzk-libgpg-error-1.28-dev/include/gpg-error.h:1557:43: error: expected ‘,’ or ‘;’ before ‘)’ token
                         const char *func) GPGRT_ATTR_NORETURN;
                                           ^
ninja: build stopped: subcommand failed.
```

Didn't yet search for the patch fixing that on master.
