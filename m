From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-fish: init at 6
Date: Sun, 24 Jun 2018 10:44:57 +0000
Message-ID: <42458.c399747086@nixpkgs.nixlore.dev>
In-Reply-To: <42458@nixpkgs.nixlore.dev>
References: <42458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42458#issuecomment-399747086
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What your current derivation does is just copy the oh-my-fish source into the output, which doesn't work very well if anybody wants to actually use it.

Reading the [oh-my-fish Readme](https://github.com/oh-my-fish/oh-my-fish#installation) I see there's an install script in `bin/install` which has an offline mode. I think wrapping this script with the `--offline` flag and the env vars for it to work would be best fit for nixpkgs, or maybe just set the env var to point to the package source, so non-offline mode still works. This wrapped install script should then be named something like `oh-my-fish-install` and put into `$out/bin` so that it is available on installation of the package. All the files oh-my-fish needs should also be in $out for it to find.

And some pointers on the current code: Use `fetchFromGitHub`, `pathsToLink` doesn't do anything in derivations, don't assign `phases` directly, the long description isn't a place to put installation instructions but rather thought for a description of the package.
