From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Sun, 02 Mar 2014 02:07:58 +0000
Message-ID: <1187.c36443601@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-36443601
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks for your proposal.

Unfortunately, it doesn't seem to fix the problem completely... My personal Hydra server is running with a grsecurity kernel and, while building nixpkgs with my patches+your patch, I ran into this problem while building pango:

```
/tmp/nix-build-pango-1.32.5.drv-0/pango-1.32.5/pango/tmp-introspectuNy3I8/.libs/lt-Pango-1.0: error while loading shared libraries: libGL.so.1: failed to map segment from shared object: Operation not permitted
Command '['/tmp/nix-build-pango-1.32.5.drv-0/pango-1.32.5/pango/tmp-introspectuNy3I8/Pango-1.0', '--introspect-dump=/tmp/nix-build-pango-1.32.5.drv-0/pango-1.32.5/pango/tmp-introspectuNy3I8/functions.txt,/tmp/nix-build-pango-1.32.5.drv-0/pango-1.32.5/pango/tmp-introspectuNy3I8/dump.xml']' returned non-zero exit status 127
make[4]: *** [Pango-1.0.gir] Error 1
make[4]: Leaving directory `/tmp/nix-build-pango-1.32.5.drv-0/pango-1.32.5/pango'
[qmake[3]: *** [all-recursive] Error 1
make[3]: Leaving directory `/tmp/nix-build-pango-1.32.5.drv-0/pango-1.32.5/pango'
[qmake[2]: *** [all] Error 2
make[2]: Leaving directory `/tmp/nix-build-pango-1.32.5.drv-0/pango-1.32.5/pango'
[qmake[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-pango-1.32.5.drv-0/pango-1.32.5'
[qmake: *** [all] Error 2
make: INTERNAL: Exiting with 5 jobserver tokens available; should be 4!
[q[q
```

So it seems that the build of pango relies on being able to load libGL.so.1, but it tries to load the one without the workaround (i.e. the one in its dependencies, built with the default `config.grsecurity = false`) rather than the one with the workaround (which gets symlinked into /run/opengl-driver by a NixOS module)...

Any suggestions?
