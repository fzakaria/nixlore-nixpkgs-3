From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] notmuch: set emacs off by default
Date: Tue, 07 Apr 2020 19:10:28 +0000
Message-ID: <84610.c610568982@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610#issuecomment-610568982
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar I think multiple outputs were made exactly for these usecases. We should get notmuch.lib to work, instead of reinventing notmuch-lib.

Technically I agree it's just that I have some opinions regarding the current implementation of this idea in Nixpkgs. This is out of scope for this PR.
This is what I got when I went back to `master` and added `"lib"` to `outputs`:

```
post-installation fixup
Moving /nix/store/9cjz23y381a66daq0m95749159p1h1bx-notmuch-0.29.3/share/man to /nix/store/ffbfvbh6p854887dx8yc8dwy066x4zmx-notmuch-0.29.3-man/share/man
rmdir: failed to remove '/nix/store/9cjz23y381a66daq0m95749159p1h1bx-notmuch-0.29.3/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/9cjz23y381a66daq0m95749159p1h1bx-notmuch-0.29.3
shrinking /nix/store/9cjz23y381a66daq0m95749159p1h1bx-notmuch-0.29.3/lib/libnotmuch.so.5.2.0
shrinking /nix/store/9cjz23y381a66daq0m95749159p1h1bx-notmuch-0.29.3/bin/notmuch
strip is /nix/store/sq2b0dqlq243mqn4ql5h36xmpplyy20k-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9cjz23y381a66daq0m95749159p1h1bx-notmuch-0.29.3/lib  /nix/store/9cjz23y381a66daq0m95749159p1h1bx-notmuch-0.29.3/bin
patching script interpreter paths in /nix/store/9cjz23y381a66daq0m95749159p1h1bx-notmuch-0.29.3
checking for references to /build/ in /nix/store/9cjz23y381a66daq0m95749159p1h1bx-notmuch-0.29.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/ffbfvbh6p854887dx8yc8dwy066x4zmx-notmuch-0.29.3-man
strip is /nix/store/sq2b0dqlq243mqn4ql5h36xmpplyy20k-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/ffbfvbh6p854887dx8yc8dwy066x4zmx-notmuch-0.29.3-man
checking for references to /build/ in /nix/store/ffbfvbh6p854887dx8yc8dwy066x4zmx-notmuch-0.29.3-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/aqh84bqs0zrfmcm5fddybi7al57j7rv9-notmuch-0.29.3-info
strip is /nix/store/sq2b0dqlq243mqn4ql5h36xmpplyy20k-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/aqh84bqs0zrfmcm5fddybi7al57j7rv9-notmuch-0.29.3-info
checking for references to /build/ in /nix/store/aqh84bqs0zrfmcm5fddybi7al57j7rv9-notmuch-0.29.3-info...
find: '/nix/store/5qv7m2ma4pzi80zj3prmpfl0bhfblf4x-notmuch-0.29.3-lib': No such file or directory
strip is /nix/store/sq2b0dqlq243mqn4ql5h36xmpplyy20k-binutils-2.31.1/bin/strip
builder for '/nix/store/gsl65x0fax54v402b384asisfflxzyg6-notmuch-0.29.3.drv' failed to produce output path '/nix/store/5qv7m2ma4pzi80zj3prmpfl0bhfblf4x-notmuch-0.29.3-lib'
error: build of '/nix/store/gsl65x0fax54v402b384asisfflxzyg6-notmuch-0.29.3.drv' failed
```
