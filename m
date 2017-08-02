From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "buildenv: read propagated-user-env-packages line-by-line"
Date: Wed, 02 Aug 2017 15:05:07 +0000
Message-ID: <27859.c319700679@nixpkgs.nixlore.dev>
In-Reply-To: <27859@nixpkgs.nixlore.dev>
References: <27859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27859#issuecomment-319700679
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah thanks. I forgot that @ttuegel fixed my earlier change here when I rolled it back.

I think it would be better to continue reading the entire file while splitting on newline and space alike. See https://github.com/NixOS/nix/pull/1482 for how that's done in Perl. The reason for this is other code (e.g. https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L309) reads the entire file (even before any of my changes).

[In https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-318737198, @oxij proposes that we switch to `\0` delimiting, which is indeed most robust. But we can still do with @oxij's XOR transition strategy: if the file contains null bytes, splt on those, else split on all white-space as I describe above.]

 @edolstra Any opinions? Not quite sure where you stand from the Nix PRs.
