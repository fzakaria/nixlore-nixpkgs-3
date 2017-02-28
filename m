From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: envForPackages (hs: with hs; [A B]) should contain all dependencies of A and B, but not A, B themselves
Date: Tue, 28 Feb 2017 15:00:45 +0000
Message-ID: <23023.c283062375@nixpkgs.nixlore.dev>
In-Reply-To: <23023@nixpkgs.nixlore.dev>
References: <23023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23023#issuecomment-283062375
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgs.haskellPackages.envForPackages (hsPkgs: with hsPkgs; [scientific attoparsec])

How exactly is that different from `ghcWithPackages (hs: with hs; [scientific attoparsec])`?

My understanding is that `ghcWithPackages` will recursively collect all dependencies of both packages and make them available to GHC. The know-know necessary for linking their dependent system libraries should be recorded in GHC's package database, so IMHO the generated environment should be equivalent to one that manually collects all dependencies and combines them into one build, no? What am I missing?
