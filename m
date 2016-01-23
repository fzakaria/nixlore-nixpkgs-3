From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sat, 23 Jan 2016 22:02:08 +0000
Message-ID: <7701.c174225777@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-174225777
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, one thing I've been thinking about:  what if `stdenv.mkDerivation` would do a similar output selection thing to `buildInputs`, `propagatedBuildInputs` et al. Then we could have e.g. `bin` as the first output in most derivations instead of `dev` - this would have an advantage of not silently breaking users' scripts that reference binaries like  `${pkgs.openssl}/bin/openssl` like the current branch does.

Downsides of that would be interaction with `overrideDerivation` - fixing that is essentially the same problem as https://github.com/NixOS/nixpkgs/issues/10721. And of course shuffling the output orders would be another massive change in this branch....
