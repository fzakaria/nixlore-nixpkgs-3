From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 17:51:43 +0000
Message-ID: <47023.c423274809@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-423274809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=1c4fd0b6-dd7e-4397-93e9-67bd673caf89)

Attempted: nethack-qt

Partial log (click to expand)
```
touch /nix/store/4nz6jj2kfc7v0hpmigsxcdz1iyb955k6-nethack-qt-3.6.1/games/lib/nethackdir/perm /nix/store/4nz6jj2kfc7v0hpmigsxcdz1iyb955k6-nethack-qt-3.6.1/games/lib/nethackdir/record /nix/store/4nz6jj2kfc7v0hpmigsxcdz1iyb955k6-nethack-qt-3.6.1/games/lib/nethackdir/logfile /nix/store/4nz6jj2kfc7v0hpmigsxcdz1iyb955k6-nethack-qt-3.6.1/games/lib/nethackdir/xlogfile
( cd /nix/store/4nz6jj2kfc7v0hpmigsxcdz1iyb955k6-nethack-qt-3.6.1/games/lib/nethackdir ; true  perm record logfile xlogfile ; \
                true  perm record logfile xlogfile ; \
                chmod 0600 perm record logfile xlogfile )
true; cp -n sys/unix/sysconf /nix/store/4nz6jj2kfc7v0hpmigsxcdz1iyb955k6-nethack-qt-3.6.1/games/lib/nethackdir/sysconf; true  /nix/store/4nz6jj2kfc7v0hpmigsxcdz1iyb955k6-nethack-qt-3.6.1/games/lib/nethackdir/sysconf; true  /nix/store/4nz6jj2kfc7v0hpmigsxcdz1iyb955k6-nethack-qt-3.6.1/games/lib/nethackdir/sysconf; chmod 0600 /nix/store/4nz6jj2kfc7v0hpmigsxcdz1iyb955k6-nethack-qt-3.6.1/games/lib/nethackdir/sysconf; bdftopcf win/X11/nh10.bdf > /nix/store/4nz6jj2kfc7v0hpmigsxcdz1iyb955k6-nethack-qt-3.6.1/games/lib/nethackdir/nh10.pcf; (cd /nix/store/4nz6jj2kfc7v0hpmigsxcdz1iyb955k6-nethack-qt-3.6.1/games/lib/nethackdir; mkfontdir);
/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash: bdftopcf: command not found
You may also want to reinstall the man pages via the doc Makefile.
install: cannot stat 'util/dlb': No such file or directory
builder for '/nix/store/5d27yina610rjxn8279znvacpa033xwg-nethack-qt-3.6.1.drv' failed with exit code 1
error: build of '/nix/store/5d27yina610rjxn8279znvacpa033xwg-nethack-qt-3.6.1.drv' failed
```
