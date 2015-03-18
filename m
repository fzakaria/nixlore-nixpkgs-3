From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace in-tree AppArmor kernel patches
Date: Wed, 18 Mar 2015 17:07:49 +0000
Message-ID: <6872.c83059871@nixpkgs.nixlore.dev>
In-Reply-To: <6872@nixpkgs.nixlore.dev>
References: <6872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6872#issuecomment-83059871
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having looked closer at the travis log, I'm not sure the failure is related to this PR.
I'm seeing
```
building gitweb.cgi

GEN gitweb.cgi

building decorate.o

CC date.o

tar: Unexpected EOF in archive

tar: Unexpected EOF in archive

building diffcore-break.o

CC decorate.o

building diffcore-delta.o

CC diffcore-break.o

building diffcore-order.o

CC diffcore-delta.o

gcc: internal compiler error: Killed (program cc1)

Please submit a full bug report,

with preprocessed source if appropriate.

See <http://gcc.gnu.org/bugs.html> for instructions.

make: *** [archive-tar.o] Error 4

make: *** Waiting for unfinished jobs....

gcc: internal compiler error: Killed (program cc1)

Please submit a full bug report,

with preprocessed source if appropriate.

See <http://gcc.gnu.org/bugs.html> for instructions.

make: *** [convert.o] Error 4

gcc: internal compiler error: Killed (program cc1)
```
and then
```
tar: Error is not recoverable: exiting now

do not know how to unpack source archive /nix/store/78zlc85xafhy7wndkwk94dznh81506b9-linux-3.2.68.tar.xz

/nix/store/3sqnsignf07mwz12fmi9r4g4vigxg3al-stdenv/setup: line 484: 6462 Killed xz -d < "$fn"

6463 Done | tar xf -

do not know how to unpack source archive /nix/store/78zlc85xafhy7wndkwk94dznh81506b9-linux-3.2.68.tar.xz

builder for ‘/nix/store/qk8dc7acfqyzr1pcyywl6vw98frz20v6-linux-config-3.2.68.drv’ failed with exit code 1

builder for ‘/nix/store/fhwcnml888irzvz2fvl3p5q6gfxf3m0b-linux-headers-3.2.68.drv’ failed with exit code 1

killing process 4998

killing process 7879

error: build of ‘/nix/store/fhwcnml888irzvz2fvl3p5q6gfxf3m0b-linux-headers-3.2.68.drv’ failed
```
Linux 3.2 at least builds for me, but building all that stuff locally is not feasible for me, so I'm not quite sure how to proceed in debugging this.
