From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluespec: init at unstable-2020.02.07
Date: Mon, 10 Feb 2020 00:02:03 +0000
Message-ID: <79468.rc376829238@nixpkgs.nixlore.dev>
In-Reply-To: <79468.patch.c9ea6afe067b@nixpkgs.nixlore.dev>
References: <79468@nixpkgs.nixlore.dev> <79468.patch.c9ea6afe067b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79468#discussion_r376829238
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bluespec/default.nix b/pkgs/development/compilers/bluespec/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  # Compiling PreludeBSV fails with more recent GHC versions
> +  # > imperative statement (not BVI context)
> +  # https://github.com/B-Lang-org/bsc/issues/20#issuecomment-583724030
> +  ghcWithPackages = haskell.packages.ghc844.ghc.withPackages (g: (with g; [old-time regex-compat syb]));
> +in stdenv.mkDerivation rec {
> +  pname = "bluespec";
> +  version = "unstable-2020.02.09";

I don't think this is a good version string, because even if `lib.compareVersion` works against it, many tools would generally expect version identifiers to begin numerically. I do, at least.

Here's my suggestion: rather than inventing this, let's just bite the bullet and follow something close to calver/semver for this. Historically, Bluespec compiler releases were tagged as `YEAR.MONTH` e.g. `2014.08`, which looks fine. So then let's extend this to support the metadata/prerelease notions of that:

```
version = "2020.02-unstable+g{builtins.substr 0 8 src.rev}
```

Where `-unstable` signifies the prerelease identifier (it might one day be `-beta2` or `-rc3` for example), and `+g$HASH` signifies the build metadata containing the git version, like in semver. But the basic major version numer is still calendar versioning.

In fact I normally even use a slightly augmented version of this, inspired by Nix itself, which tracks the number of commits to the head that you target. So it would actually, in this case, be:

```
vcsRev = "68"; # 68 commits as of 05c8afb08078e437
version = "2020.02-unstable+${vcsRev}-g{builtins.substr 0 8 src.rev}
```

Which would look something like `bluespec-2020.02-unstable+68-g05c8afb0` which is wordy, but very accurate. (The `68` can be generated via `git log --format=oneline | wc -l`)

In the event of a stable release, we'd just change it to e.g. `version = "2020.03"` or something.

Does this sound reasonable?
