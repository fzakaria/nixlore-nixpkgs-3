From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskell: Split boot libraries into individual outputs (take 2)
Date: Wed, 11 Jul 2018 22:29:04 +0000
Message-ID: <43070.c404330548@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070#issuecomment-404330548
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin I think that should move us away from a multiple output direction then? If you notice there's some wrapping with a `-B` that is how GHC finds itself. We can replace that, in the GHC shim derivation, with a different `-B ...` to a boot directory without any libraries.

We can also protype the shimming + fresh separately-built boot libraries with the prebuilt GHCs and prebuilt-GHC-built-`hscolour`, which will help with debug cycles too.

CC @matthewbauer
