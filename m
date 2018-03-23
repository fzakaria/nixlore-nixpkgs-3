From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Fri, 23 Mar 2018 00:04:00 +0000
Message-ID: <37012.c375496900@nixpkgs.nixlore.dev>
In-Reply-To: <37012@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#issuecomment-375496900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37012&attempt_id=3e1788f4-9569-47f7-9ee8-370be9df6e66)

Attempted: gettext, libiconv, pcmciaUtils, streamripper

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.libiconv

Partial log (click to expand)
```
                 from ../src/journal/journal-vacuum.c:31:
/nix/store/41wkhq8nwbdcvamlfs691c0yhkhh1lrv-libgpg-error-1.28-dev/include/gpg-error.h:1557:43: error: expected ‘,’ or ‘;’ before ‘)’ token
                         const char *func) GPGRT_ATTR_NORETURN;
                                           ^
[221/1464] Compiling C object 'src/journal/journal-client@sta/journal-send.c.o'.
/bin/sh: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
ninja: build stopped: subcommand failed.
builder for ‘/nix/store/b4x8l1jsyzg3vvb32qwi7dn28mpy2bh9-systemd-237.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/vnyyz16yzavim6ah5636ylfq19fz5aac-pcmciautils-018.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/vnyyz16yzavim6ah5636ylfq19fz5aac-pcmciautils-018.drv’ failed
```
