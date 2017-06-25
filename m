From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: load default inputs and functions before setup hooks
Date: Sun, 25 Jun 2017 15:45:12 +0000
Message-ID: <26844.c310910230@nixpkgs.nixlore.dev>
In-Reply-To: <26844@nixpkgs.nixlore.dev>
References: <26844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26844#issuecomment-310910230
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with
```
xz -c -5 < "$inputfile" > archive.dir.tar.xz-t && mv archive.dir.tar.xz-t archive.dir.tar.xz
unxz: unrecognized option: 5
Makefile:2221: recipe for target 'archive.dir.tar.xz' failed
make[4]: *** [archive.dir.tar.xz] Error 1
make[4]: Leaving directory '/tmp/nix-build-gettext-0.19.8.drv-0/gettext-0.19.8/gettext-tools/misc'
Makefile:2026: recipe for target 'all-recursive' failed
make[3]: *** [all-recursive] Error 1
make[3]: Leaving directory '/tmp/nix-build-gettext-0.19.8.drv-0/gettext-0.19.8/gettext-tools'
Makefile:1892: recipe for target 'all' failed
make[2]: *** [all] Error 2
make[2]: Leaving directory '/tmp/nix-build-gettext-0.19.8.drv-0/gettext-0.19.8/gettext-tools'
Makefile:413: recipe for target 'all-recursive' failed
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-gettext-0.19.8.drv-0/gettext-0.19.8'
Makefile:369: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/05mzxyj2cm73ixsrlv4f6swxvw7p5yv4-gettext-0.19.8.drv’ failed with exit code 2
```
which does not seem to be related to my changes?
