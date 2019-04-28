From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: propagatedUserEnv could be extended to better specify how to integrate the package into the environment
Date: Sun, 28 Apr 2019 21:46:17 +0000
Message-ID: <60278.c487418191@nixpkgs.nixlore.dev>
In-Reply-To: <60278@nixpkgs.nixlore.dev>
References: <60278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60278#issuecomment-487418191
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice if we considered abstract dependencies (for example icon theme) as well.

I suppose that it would be up to helpers and conventions. `buildEnv` probably shouldn't know about such specific things, but should receive sufficient information to know what to link where.

By the way, I have recently learned that there are actually two `buildEnv` implementations, the Perl one in nixpkgs (`pkgs/build-support/buildenv`) and the [C++ one that is built into Nix](https://github.com/NixOS/nix/blob/master/src/libstore/builtins/buildenv.cc). The latter one is used by `nix-env` for managing channels, managing profiles in `/nix/var/nix/profiles` (tracking the current and previous generations), and managing the content of user profiles (`nix-env -i/-e`). The former two uses are pretty basic (they just manage symlinks in a directory), so they would not be affected by any extensions of the `buildEnv` concept. However management of the user profile (content of `~/.nix-profile`) is a problem here, as any feature implemented in the nixpkgs `buildEnv` would not be available for `nix-env` user profiles. It is also a technical problem because `passthru` and `meta` attributes are unavailable in the context of that builtin `buildEnv` code (that's why `nix-support/propagated-build-inputs` exists - only so that the builtin `buildEnv` can find those propagated packages).

So I am hoping that `nix-env -i/-e` gets deprecated soon, to enable us to make improvements in `buildEnv` without being held back by `nix-env`.
