From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Thu, 03 Sep 2015 10:07:48 +0000
Message-ID: <8567.c137399042@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-137399042
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember this issue with a curse each time I fix a checksum for `bundler_HEAD` or `cabal2nix` (although we don't use `deepClone` for the latter now, yay!) My two cents: I've made a simple wrapper around `git` which prints every command to stderr.
- `bundler_HEAD` uses `git reset` and `git ls-files -z`. I suppose all Ruby gems from git use those (via `buildRubyGem`).
- `EventStore` uses `git rev-parse --abbrev-ref HEAD`, `git log -n1 --pretty=format:%H@%aD HEAD` (and several other formats -- `%H` and `%aD`) and a bunch of `git checkout`s (trying to revert files).
- `openshift` is broken.
- There are no more packages using `leaveDotGit`/`deepClone`!
