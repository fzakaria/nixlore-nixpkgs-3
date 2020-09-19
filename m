From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add liquid rescale build option
Date: Sat, 19 Sep 2020 09:24:06 +0000
Message-ID: <83149.c695189832@nixpkgs.nixlore.dev>
In-Reply-To: <83149@nixpkgs.nixlore.dev>
References: <83149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83149#issuecomment-695189832
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks great!  IMHO packages in nixpkgs should always be built with the maximum set of features enabled.  (Because it's hard to substitute e.g. imagemagick with your own version if it is used as a dependency by something else.)

1. This changes causes a lot of rebuilds (because many packages depend on imagemagick).  Please make this PR to `staging` instead of `master`.  (You can edit this PR, no need to make a new one.)
1. Can we also add this dependency to `imagemagick7`?
1. Please add `liblqr1 = null;` to the overrides in the `imagemagick_light` package.  (This is in the `pkgs/top-level/all-packages.nix` file).
