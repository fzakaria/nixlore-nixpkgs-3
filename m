From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gradle2nix: init
Date: Tue, 28 Jan 2020 19:16:26 +0000
Message-ID: <77422.c579409414@nixpkgs.nixlore.dev>
In-Reply-To: <77422@nixpkgs.nixlore.dev>
References: <77422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77422#issuecomment-579409414
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @petabyteboy Looks like `ma1sd` was checked out at the `2.2.1` branch instead of `2.1.1`.
> 
> Also, I have a concern with the approach here. Since the same `gradle-env.nix` is used for each package using `buildGradle`, I won't be able to change the JSON schema for `gradle-env.json`. I've already done so for gradle2nix 1.0.0-rc1, which would require an update to every package using `buildGradle`, both in `nixpkgs` and for out-of-tree callers importing `buildGradle` from `nixpkgs`.

Thanks for noticing, I did not really think about this.
I think we should definitely get the changes done to the format in gradle2nix 1.0.0-rc1 into this PR. Of course it would be nice to see a more stable format, but if it does require another change, ...

> 
> So there are a few options here:
> 
> 1. Do nothing, and maybe leave a comment in the `gradle2nix` derivation that all `buildGradle` callers need to have `gradle2nix` re-run to generate a new gradle-env JSON file.

... I think option 1. is the best. since it is okay to require all gradle2nix applications to be updated when gradle2nix is has changes to the gradle-env.json format. Additionally I will add an updater script to each individual package to make this easier.

> 2. Make an `updateScript` function, similar to `gnome3.updateScript`, which calls `gradle2nix` when updating `buildGradle` packages, making it a bit more convenient to update `gradle-env.json` files all-at-once when updating `gradle2nix` itself.

I already wanted to implement an updater script for each package even without the possibility of changes to gradle-env.json, but now it is even more useful. 

> 3. Bundle `gradle-env.nix` with each package, instead of using the `yarn2nix`-style approach.

I am strongly opposed, since this would lead to code duplication, and in the end it would not be less work to do a proper upgrade of gradle2nix.

> 4. Modify `gradle2nix` to be a bit more convenient to bundle in `nixpkgs`. For example, flattening `gradle-env.json` into `gradle-env.nix` and making the latter a single file we can bundle in `nixpkgs`.

I am not sure what exactly you mean by this. I think the gradle2nix application itself is already easy to package. For other packages using buildGradle, I would see it as a big disadvantage if we have to duplicate the whole buildGradle expression for each package, so I am very happy with the current approach.

> 
> Thoughts?
