From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing documentation: Override compile flags for a package
Date: Sat, 11 Feb 2017 17:38:39 +0000
Message-ID: <22668.c279162308@nixpkgs.nixlore.dev>
In-Reply-To: <22668@nixpkgs.nixlore.dev>
References: <22668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22668#issuecomment-279162308
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`overrideAttrs` overrides the arguments passed to `mkDerivation`, so it overrides what you put inside of `mkDerivation { ... }`.

`makeFlags` is a parameter of `mkDerivation` so if you update it, the `buildPhase` should take that into account.
