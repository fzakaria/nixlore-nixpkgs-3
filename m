From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [wip] meson: append new items to the original rpath
Date: Wed, 08 Nov 2017 19:37:15 +0000
Message-ID: <31228.rc149774741@nixpkgs.nixlore.dev>
In-Reply-To: <31228.patch.7214d0f6f7a6@nixpkgs.nixlore.dev>
References: <31228@nixpkgs.nixlore.dev> <31228.patch.7214d0f6f7a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31228#discussion_r149774741
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/rpath.patch b/pkgs/development/tools/build-managers/meson/rpath.patch
> @@ -1,12 +1,353 @@
> [...]
> +-            is_le = True
> +-        elif data[5] == 2:
> +-            is_le = False
> +-        else:
> +-            sys.exit('File "%s" has unknown ELF endianness.' % self.bfile)
> +-        return ptrsize, is_le
> +-
> +-    def parse_header(self):

When it goes into the tree, I'd suggest making the patch as small as possible so that it's not a maintenance burden. You probably already have that in mind, but just in case...

Since Python functions can be redefined, the most forward-compatible way of doing this is storing patchelf versions of `self.print_soname()` and `self.fix_rpath()` in a `.py` file that then will be appended to `scripts/depfixer.py` in `patchPhase`.
