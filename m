From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Fri, 20 Mar 2020 07:32:03 +0000
Message-ID: <82342.c601568198@nixpkgs.nixlore.dev>
In-Reply-To: <82342@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#issuecomment-601568198
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I was messing with https://github.com/NixOS/nixpkgs/pull/82982, I noticed that, when combined with this PR, `ripgrep` would fail to compile because of its `preFixup` -- it wants to `cd $releaseDir/build/ripgrep-*/out`, but there are multiple directories that match that glob (most likely due to the tests being compiled in release mode)!

I have no idea how this should be worked around, but it's something that should be dealt with before this merges. This worked in the past (I assume) because there was only 1 possible match in the `$releaseDir` due to the tests being run in debug mode.

(I guess I didn't properly test this with `ripgrep` earlier, because it fails similarly on 11.0.2 -- that's a failing on my part and I will try to be more careful about these kinds of assertions in the future.)

~~EDIT: Originally, I was thinking we could use the `--target-dir` flag, but this changes where it outputs to as well as where it reads from. This might require some magic.~~

~~EDIT2: Or we could just change the `cp`s to `cp -n` -- the outputs should all be the same, so it shouldn't matter which one gets copied. Maybe this is another instance of something that should be changed to improve robustness.~~

EDIT4: The real solution (IMHO) is to use the `installShellCompletion` and `installManPage` helpers on that globbed path instead of `cd`ing to it or `cp`ing the files, e.g. `installShellCompletions --zsh $releaseDir/build/ripgrep-*/out/_rg`. No problems with that solution, so far.

---

EDIT3: Probably the most annoying side-effect of this change is `rg`, `rg-edd1cb3b1163a7ff`, and `integration-3cd6ef3798b37d0e` get installed to `bin/` -- is there any way to reliably detect these hash-appended executables and not copy them?
