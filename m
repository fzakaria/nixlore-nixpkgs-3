From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustc: 1.0.0 -> 1.1.0
Date: Fri, 10 Jul 2015 01:18:08 +0000
Message-ID: <8668.c120192629@nixpkgs.nixlore.dev>
In-Reply-To: <8668@nixpkgs.nixlore.dev>
References: <8668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8668#issuecomment-120192629
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually nix will not rebuild the same package unless the inputs have changed. Right now, on your machine, even though you changed the git revision, nix still thinks the inputs haven't changed because the input hash hasn't changed.

So what I do in this case is to change the last character of the hash (to a zero, for example), which makes Nix think that the input _has_ changed. If you then tell Nix to build the package, Nix will rebuild it (because the hash changed), then it will complain about a wrong hash and tell you the correct one at the same time (like in the error message I showed above).

There is a more standard solution to rebuild a package, which involves running `nix-store --delete /nix/store/<derivation-path>` and then `nix-build` it. However, this is much harder to get right unless you're sure you know what you're doing, because nix will refuse to delete something when there are references to it somewhere in the nix store or in some profile, and also, you'd have to be sure you're deleting the right derivation. For example, in this case, the right derivation to delete wouldn't be the `cargo` package, it would be the `src` attribute of the cargo derivation (i.e. the result of `fetchgit`)...

So I think the first suggestion I mentioned, although hackier, is easier to get right.
