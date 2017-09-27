From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Add enableBootLibPIC option.
Date: Wed, 27 Sep 2017 13:28:25 +0000
Message-ID: <29829.c332520432@nixpkgs.nixlore.dev>
In-Reply-To: <29829@nixpkgs.nixlore.dev>
References: <29829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29829#issuecomment-332520432
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it is possible to get GHC to link against a different set of wired-in packages by simply using the right `-L` flags, so it should be possible to write `ghcWithPICPackages` by using a wrapper script.

If there's no interest in supporting position independent code at all, perhaps it would at least be acceptable to refactor these derivations to make it easier to do the requisite override. Each GHC derivation is factored slightly differently; some define `buildMK`, while others work without even writing the `build.mk` file. Users would have to write GHC version-specific overrides, unless I'm missing something here.
