From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of sha1 for fixed-output derivations in nixpkgs
Date: Sun, 15 Sep 2024 11:53:39 +0000
Message-ID: <77238.c2351557369@nixpkgs.nixlore.dev>
In-Reply-To: <77238@nixpkgs.nixlore.dev>
References: <77238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77238#issuecomment-2351557369
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went and updated the list in the issue, checking all files not yet marked as done (in some cases updating their path) and adding a few I found with `rg -l -g '*.nix' -g '*.json' 'sha1 = "|"sha1": "|"sha1-' pkgs/`.

PS: I looked through the remaining cases, and
- `androidenv` generates those files based on upstream metadata from https://dl.google.com/android/repository/, which only contains SHA-1 hashes ;
- same for `minecraft-servers`, getting metadata from https://launchermeta.mojang.com/ ;
- `rippled` seems to be a false negative: SHA-1 hashes exist in its `package.nix` file...  which nothing seems to refer to?
  I opened #342054
- `yarn2nix-moretea` has been discussed above.

The most sensible approach for `androidenv` and `minecraft-servers` might be to get the upstream to publish metadata with non-broken hashes.  Do we have relevant contacts at Google and Mojang?
