From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell infra: Use splicing like normal `callPackage`
Date: Wed, 11 Jul 2018 18:27:32 +0000
Message-ID: <43264.c404266529@nixpkgs.nixlore.dev>
In-Reply-To: <43264@nixpkgs.nixlore.dev>
References: <43264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43264#issuecomment-404266529
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it already functions as the `_compiler` meta-package and indeed needs the rename bad.

If every package used the actual `ghc` from the previous stage, there'd be only one possible bootstrapping chain. But we bootstrap many: e.g. many GHCs from the same binary GHC, or GHCJS vs cross GHC from the same native GHC. The compiler may be drawn from the previous stage, but the choice of compiler is made in the current stage and thus `_compiler` should be bound there.
