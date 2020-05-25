From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Mon, 25 May 2020 01:42:58 +0000
Message-ID: <88821.c633337157@nixpkgs.nixlore.dev>
In-Reply-To: <88821@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#issuecomment-633337157
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"No license provided" isn't the same as "public domain", it's actually the opposite. Things are "all rights reserved" by default; to release something into the public domain requires an explicit waiver of automatic copyright protection (and even then it's only valid in some jurisdictions).

Even if there was a clear statement that all the copyrightable work of the reverse-engineers was MIT-licensed, it still wouldn't mean that the package as a whole can be used and redistributed under those terms, since that would require *all* the copyright holders of the work to MIT-license their contributions, and Nintendo have an extremely plausible copyright claim to the reverse-engineered source code it's based on (it compiles to an executable bit-identical to theirs, and was almost certainly originally machine-decompiled from it to begin with). In that case, the licensing situation could be documented like:

```nix
{
  meta = with stdenv.lib; {
    license = [
      # Original game code
      licenses.unfree
      # Work by reverse-engineers
      licenses.mit
    ];
  };
}
```

But unfortunately, there's no getting away from the `unfree` here, short of clean-room reverse engineering the entire game from scratch without any use of a decompiler.

> Indeed, i wanted to support this, and as you said not use a direct hash, but i wasn't sure how to go about it. I've based the user input of the rom on [mathematica](https://github.com/NixOS/nixpkgs/blob/3c4096f18bde58a6d7f2edc4defea2765e0b496f/pkgs/applications/science/math/mathematica/9.nix#L28), as im not aware of a better way to do this.

I think the best approach here is probably to take a `baseRom` argument that replaces the `requireFile` expression if it's not `null` so that people can override it if they want. The existing default seems fine to me, especially if it's used in existing packages for proprietary software (I hadn't seen `requireFile` used before).
