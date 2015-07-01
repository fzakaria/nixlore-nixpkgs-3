From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt54: fix setup-hook.sh, lib/ was not populated in some cases
Date: Wed, 01 Jul 2015 19:03:03 +0000
Message-ID: <8590.c117796522@nixpkgs.nixlore.dev>
In-Reply-To: <8590@nixpkgs.nixlore.dev>
References: <8590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8590#issuecomment-117796522
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing I almost forgot:
This _was_ an intentional design choice. If some build tool does not follow the symlinks, the build will fail because the output will retain references to the temporary build directory. This is by design! C++ compilers do not resolve symlinks, but they also reference the original packages through `NIX_CFLAGS_LINK`. If qmake or CMake puts the symlink farm ahead of the original packages in the library search path, the build will probably fail.
