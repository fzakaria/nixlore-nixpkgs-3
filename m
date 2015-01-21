From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable static libraries in "gmp" to allow static linking of Haskell programs.
Date: Wed, 21 Jan 2015 18:02:56 +0000
Message-ID: <5855.c70888274@nixpkgs.nixlore.dev>
In-Reply-To: <5855@nixpkgs.nixlore.dev>
References: <5855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5855#issuecomment-70888274
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a problem for me. They could even be in separate outputs later, but another option is to have static-only and dynamic-only `gmp` packages, as the object files do have to be compiled separately anyway (with different compiler options). Then ghc would just depend on both, and most would depend only on the dynamic one.
