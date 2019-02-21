From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages.nix: cleanup, remove `res.` (next stage super)
Date: Thu, 21 Feb 2019 15:37:42 +0000
Message-ID: <56119.c466045999@nixpkgs.nixlore.dev>
In-Reply-To: <56119@nixpkgs.nixlore.dev>
References: <56119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56119#issuecomment-466045999
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I don't like `res` because it's such a global solution to a local problem: nothing else that doesn't need it should be confused by some big extra fix point.

I don't think `super` will work because the tests would add an overlay after, and pinentry is defined in the same overlay as the super reference so the super will be resolved by "looping back around" to hit the final self. (I'm not totally sure I got this right though.)

The `*-real` style solution is nice because while it does leak a new name, this allow overriding all at once, which is nice if one wants do a non-variant-specific change. I suggested the "real" suffix because I thought of `pinentry` as a metapackage like `libc` vs `glibc`. But since there's only one pinentry, but many configuration options, something like `pinentryBase` might be better.

If we don't care about overriding all at once, then @danbst's is the best solution of all as it's truely local. Great idea @danbst!!
