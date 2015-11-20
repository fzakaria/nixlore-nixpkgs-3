From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: use autoconf patch and remove in-house patching
Date: Fri, 20 Nov 2015 09:06:43 +0000
Message-ID: <11127.c158330979@nixpkgs.nixlore.dev>
In-Reply-To: <11127@nixpkgs.nixlore.dev>
References: <11127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11127#issuecomment-158330979
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now finished a test against staging as well (i.e. the tree exactly as in this pull request), both the native and cross builds. Maybe it is useful to list the changes from native staging:
- The native build on staging builds both static and dynamic libraries - I do not know whether this is intentional or not. With this patch, the native build will no longer build the static library, only the dynamic library will be built. If for whichever reason the static library had any use anywhere, we could reinstate it through a configure flag (and include a comment of why it is needed).
- With this patch, the bzip2 executable is no longer statically linked to libbzip2 (as the static library isn't built), and therefore it is smaller in size.
- The native build did not include a pkgconfig file. With this patch, it does.

The mingw cross build produced is byte-for-byte identical to the one from patch #11126 (except for reference to the bzip2 lib path the nix store in the pkgconfig file, which obviously has to be different).

Is there anything else I should be testing? For the sake of it, I also built nix; this worked.

Darwin wasn't tested; unfortunately I don't have the hardware to do so. So it would be good if someone with the hardware would test the build before we merge this (at least if this patch is desirable). I checked the macports repository, but they also use an in-house custom patched version of the makefile:

https://svn.macports.org/repository/macports/trunk/dports/archivers/bzip2/Portfile
