From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Mon, 06 Nov 2017 12:14:37 +0000
Message-ID: <31263.c342131371@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-342131371
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Do you plan to apply this patch to glibc 2.26? If so, I can rebase it on glibc 2.26 and resolve this.

I also had patched `_dl_non_dynamic_init` but dropped because I didn't see it as necessary. However, come to think of it, if we are to switch to `NIX_LD_LIBRARY_PATH` for OpenGL system-wide, this indeed should be moved to `_dl_init_paths` so that we support statically linked OpenGL applications.

@edolstra This is not only for games, or proprietary software; see https://github.com/NixOS/nixpkgs/issues/31136#issuecomment-341680064: avrdude is GPL'd. Quite a few games on Steam are open-source, too. This is essentially to make Nix composable with other package managers (PlatformIO, Steam): some of the software they distribute presumes that `LD_LIBRARY_PATH` is empty (or at least non-essential) and rewrites it.

What is really ugly here is mutability of environment variables. If `LD_LIBRARY_PATH` was to be append-only, this would not be an issue. Perhaps we should patch `setenv` instead? (not joking)
