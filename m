From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: propagate man and info to propagated-build-inputs
Date: Mon, 06 Aug 2018 12:05:52 +0000
Message-ID: <44516.c410685726@nixpkgs.nixlore.dev>
In-Reply-To: <44516@nixpkgs.nixlore.dev>
References: <44516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44516#issuecomment-410685726
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this actually work? I don't think either `environment.systemPackages` or `nix-env -i` will follow propagated build inputs.

I'm not sure as I can't reproduce the original issue.

https://github.com/NixOS/nixpkgs/issues/43547#issuecomment-410093707 says

> `nix-support/propagated-build-inputs`, which is strictly stronger

and I made this assuming that's correct. But if it's not, then I feel like `propagated-user-env-packages` makes more sense there semantically (judging by the name, not by the actual semantics whatever it is).

Thinking some more about this, however, I think that a better way is to simply sidestep all of this and symlink `.man` and `.info` outputs to the originals like so

```nix
ln -s ${bintools.man} $man
```

instead of doing it like now

```nix
printWords ${bintools.man or ""} >> $man/nix-support/propagated-build-inputs
```

(or `propagated-user-env-packages` like it was before). I'm now rebuilding `stdenv` with that change to see what happens (found 1 bug in `stdenv` already).

Btw, if we are discussing this, there's also `nativeTools` option which does similar things in `bintools-wrapper`, that goes to `propagated-user-env-packages` (and I think that's correct, semantically speaking).
