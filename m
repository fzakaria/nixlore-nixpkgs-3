From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Executables built by GHC 7.8.2 need to have DYLD_LIBRARY_PATH set in a wrapper
Date: Sun, 25 May 2014 09:13:57 +0000
Message-ID: <2488.c44126508@nixpkgs.nixlore.dev>
In-Reply-To: <2488@nixpkgs.nixlore.dev>
References: <2488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2488#issuecomment-44126508
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I discovered what the underlying problem was:

When building an executable in a temporary directory, the rpath that get "baked in" refers to the directory of the dylib _in that temp directory_.  You can see this by setting `DYLD_PRINT_RPATHS=1` and then running an executable like `pandoc`.

What this patch does is to add another rpath after the executable is built: the directory where the dylib will be installed in the store.  Previously, since this directory did not exist yet and we were not informing the linker of its location, there was no way for OS X to know that it should look for its dependencies there.
