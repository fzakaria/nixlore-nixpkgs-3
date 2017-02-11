From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing documentation: Override compile flags for a package
Date: Sat, 11 Feb 2017 17:40:24 +0000
Message-ID: <22668.c279162421@nixpkgs.nixlore.dev>
In-Reply-To: <22668@nixpkgs.nixlore.dev>
References: <22668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22668#issuecomment-279162421
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generic builder / `stdenv.mkDerivation` already defines phases https://nixos.org/nixpkgs/manual/#sec-stdenv-phases, so the `buildPhase` already exists.

In some cases we explicitly pass a `buildPhase` because we want to do things differently. In that case passing `makeFlags` won't work unless our new `buildPhase` takes that parameter in account.
