From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: 0.27.4 -> 0.28.3
Date: Sat, 02 Feb 2019 06:09:51 +0000
Message-ID: <55069.c459939286@nixpkgs.nixlore.dev>
In-Reply-To: <55069@nixpkgs.nixlore.dev>
References: <55069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55069#issuecomment-459939286
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Execution dies with this message on my machine

Strange!

1) Does it work if you install it into your profile? Just a thought.
2) Since we create a wrapper that sets `LD_LIBRARY_PATH`, maybe that's interacting badly with whichever of `RPATH` or `RUNPATH` is being set in the `autoPatchELF`'ing.  A possible fix that doesn't require diving into that too deeply ;) is to try something like this: https://github.com/dtzWill/nixpkgs/commit/d0ebf345f64f7ad2cae6347c4c899103b50efb98 .  Maybe that'll do the trick?
3) The libraries in `$out/share/trilium` don't have `rpath`/`runpath` set for the libraries they need, which maybe they should.
4) Does trilium run for you with any version (before this PR, for example)?
