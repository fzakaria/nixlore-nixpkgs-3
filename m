From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell infra: Make sure packages get custom stdenv
Date: Tue, 22 Aug 2017 19:33:32 +0000
Message-ID: <28478.c324128895@nixpkgs.nixlore.dev>
In-Reply-To: <28478@nixpkgs.nixlore.dev>
References: <28478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28478#issuecomment-324128895
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti one of the goals of 74f5fe50 was to allow passing in a custom stdenv, which would be used for `genericBuilder`'s `mkDerivation` call. That does work, but if packages take `stdenv` as an parameter for any reason, they'll get the default one instead. This change remedies it.

I use custom stdenvs to fix the sierra issue without rebuilding GHC to hard-code a different C toolchain.
