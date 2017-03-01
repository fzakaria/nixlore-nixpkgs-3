From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: envForPackages (hs: with hs; [A B]) should contain all dependencies of A and B, but not A, B themselves
Date: Wed, 01 Mar 2017 12:15:35 +0000
Message-ID: <23023.c283325006@nixpkgs.nixlore.dev>
In-Reply-To: <23023@nixpkgs.nixlore.dev>
References: <23023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23023#issuecomment-283325006
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's correct. We have some packages that build incredibly slowly outside of `cabal repl` and we would like to set up an environment where we can `cabal repl` on them simultaneously, without having to wait 5 minutes for Nix to build them.
