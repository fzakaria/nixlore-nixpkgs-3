From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: fix modules
Date: Sat, 03 Feb 2018 19:48:58 +0000
Message-ID: <33069.c362848793@nixpkgs.nixlore.dev>
In-Reply-To: <33069@nixpkgs.nixlore.dev>
References: <33069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33069#issuecomment-362848793
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My platform is NixOS, as stated in the PR description. x86_64. I don't get it.. that attribute is really missing, and any package that uses `idris-wrapper.nix` and tries to inherit its `platforms` will surely fail, plain as day.
Not sure how `symlinkJoin` fits in the picture... I read the source at https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders.nix#L76 and it just passes on the args you give it, more or less.

Here's the story again, if it wasn't clear from the description. There's an `idris` package that has a `meta.platforms` attribute. Lightyear inherited the platforms attribute from it. But then `idris-wrapper` was created to address  #10450 and replaced `idris` in lightyear etc. It did not define a `platforms` attribute. So the the packages that tried to inherit it, like lightyear, failed with attribute not found. So I added the attribute.

I suspect you're somehow not building the right nixpkgs. I don't see how anything else (eg. sandbox) could affect this, I traced the evaluation and couldn't find any way to divine `platforms`.

This discussion is getting a bit out of hand for a straightforward one-line change, and I'm sorry to mention this but a lot of the above comments didn't check out. I'm convinced though that we're both acting in good faith and want the same thing (working nixpkgs) so maybe we need a fresh perspective. Let's let someone else take a look. @joachifm could you check this out please?

Basically:
```
nix-build /path/to/nixpkgs --attr idrisPackages.lightyear
```
On current master, It should fail with `error: attribute ‘platforms’ missing`, and this PR will fix it so should be merged. If not, I missed something weird, but it still fails for me, and we should find out why.
Thank you, and happy coding!
