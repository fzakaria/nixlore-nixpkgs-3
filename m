From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub inconsistent hash
Date: Mon, 30 Apr 2018 13:43:02 +0000
Message-ID: <39308.c385401641@nixpkgs.nixlore.dev>
In-Reply-To: <39308@nixpkgs.nixlore.dev>
References: <39308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39308#issuecomment-385401641
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer the issue is that Nix never even sees the case conflict, unless I'm misunderstanding you.

If you run `git clone` on linux, in pseudocode it just does something like the following:

```
write("fileWithCASEA.txt", "content-for-all-caps")
write("fileWithCaseB.txt", "content-for-not-all-caps")
```

On Linux, that results in two files. On a case-insensitive (but preserving) filesystem, that produces a single file whose name is `fileWithCASEA.txt` but whose content is "content-for-not-all-caps". The first line creates the file and the second line overwrites its content. This is why even on a fresh untouched clone of a git repo with conflicts like this (like the Linux one, or the darling one), a `git status` shows changes: because in the very process of cloning, `git` is inadvertently making unwanted changes to the files it manages.

By the time Nix sees any of these directory trees to hash the fixed-output derivations, they just contain nonsense with no indication as to how they got that way, and a single hash isn't big enough (or structured enough) to preserve information on individual filenames or such to indicate that a case screwup occurred. The only way I can think of to catch it would be to monitor file creation and write events in child processes, which we could conceivably do inside Nix on macOS with `dtrace`. Unfortunately, because we use `/bin/sh` so widely and SIP blocks `dtrace` on "system binaries" by default, we wouldn't be able to catch bad case behavior in shell scripts interpreted by `/bin/sh`. But even with all this `dtrace` wizardry, we'd only be able to emit a warning that someone used inconsistent casing inside a child process. A fair amount of work for a better error message! I'm happy to provide guidance if you want to explore it, but there's also the lingering question of how to monitor children from the Nix side: either we depend on the `dtrace` binary which isn't currently built by Nix (so you'd need developer tools), or we depend on the library, which also isn't built by Nix.

Somewhat relatedly, @shlevy has done some work on this for Hackage, basically (as I remember it) figuring out how to optimally partition and extract a big tarball with case overlaps to multiple directories so they don't overlap on the target filesystem. This only works (without significant other patch-up work) if the end result doesn't need to coexist though, which isn't the case with darling and Linux because they have a bunch of `#include` directives that assume the headers are distinguishable. Even if we put the conflicted headers into separate `-I` paths, it's not as if the header search logic would know how to prioritize the perfect case match over the imperfect one.
