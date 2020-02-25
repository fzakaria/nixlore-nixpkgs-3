From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gambit should use the gcc it was compiled with
Date: Tue, 25 Feb 2020 00:22:04 +0000
Message-ID: <78921.c590616439@nixpkgs.nixlore.dev>
In-Reply-To: <78921@nixpkgs.nixlore.dev>
References: <78921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78921#issuecomment-590616439
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #80224 for the latest version of my fixes:

1. I now removed the `(makeStaticLibraries openssl)` from `gambit/build.nix` in addition to commenting out more of the same in the gerbil build. Is that what your comment was referring to?

2. I also help Gerbil find its `GERBIL_HOME` where Nix puts it.

3. While Gambit can run with clang, it is much slower with it, because Gambit can take advantage of some GCC-only optimizations that clang doesn't have (IIUC; maybe clang has the equivalent, just not in a way that Gambit knows about, but I am not familiar with Gambit internals). Thus I'm using GCC even on macOS.

4. I'm not sure what the best way to use gsc with nix is, but I have two solutions that you may or may not like: use `nix-shell` with a recipe that depends on gambit, or use the `gerbil-nix-env.sh` script from https://github.com/fare/gerbil-utils
