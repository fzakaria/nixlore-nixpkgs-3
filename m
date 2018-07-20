From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 20 Jul 2018 23:16:34 +0000
Message-ID: <43795.c406749157@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-406749157
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found and PRd a fix for another cabal issue that needs to be merged to make static linking reasonable:

https://github.com/haskell/cabal/pull/5451

This passes `--ld-option` through to GHC so that we can specify extra options in `configureFlags` that are needed only for static linking.

I've also added it to the overview in the issue description.
