From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gradle2nix: init
Date: Sun, 26 Jan 2020 19:52:42 +0000
Message-ID: <77422.c578536620@nixpkgs.nixlore.dev>
In-Reply-To: <77422@nixpkgs.nixlore.dev>
References: <77422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77422#issuecomment-578536620
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy Looks like `ma1sd` was checked out at the `2.2.1` branch instead of `2.1.1`.

Also, I have a concern with the approach here. Since the same `gradle-env.nix` is used for each package using `buildGradle`, I won't be able to change the JSON schema for `gradle-env.json`. I've already done so for gradle2nix 1.0.0-rc1, which would require an update to every package using `buildGradle`, both in `nixpkgs` and for out-of-tree callers importing `buildGradle` from  `nixpkgs`.

So there are a few options here:

1. Do nothing, and maybe leave a comment in the `gradle2nix` derivation that all `buildGradle` callers need to have `gradle2nix` re-run to generate a new gradle-env JSON file.
2. Make an `updateScript` function, similar to `gnome3.updateScript`, which calls `gradle2nix` when updating `buildGradle` packages, making it a bit more convenient to update `gradle-env.json` files all-at-once when updating `gradle2nix` itself.
3. Bundle `gradle-env.nix` with each package, instead of using the `yarn2nix`-style approach.
4. Modify `gradle2nix` to be a bit more convenient to bundle in `nixpkgs`. For example, flattening `gradle-env.json` into `gradle-env.nix` and making the latter a single file we can bundle in `nixpkgs`.

Thoughts?
