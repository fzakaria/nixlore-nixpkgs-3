From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: fix package sets based on integer-simple
Date: Wed, 11 Jul 2018 21:14:21 +0000
Message-ID: <43367.c404311452@nixpkgs.nixlore.dev>
In-Reply-To: <43367@nixpkgs.nixlore.dev>
References: <43367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43367#issuecomment-404311452
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this actually is needed. `buildHaskellPackages` just affects how build tools and `Setup.hs` is built, not now `GHC` is built. That, very confusingly, is `bootPkgs`, which is passed to each GHC. Unless it's cross the GHCs will shadow each other, and should be the same anyways. Let me check.
