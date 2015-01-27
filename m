From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install xmonad and xmobar due to GHC errors
Date: Tue, 27 Jan 2015 09:38:04 +0000
Message-ID: <5980.c71616505@nixpkgs.nixlore.dev>
In-Reply-To: <5980@nixpkgs.nixlore.dev>
References: <5980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5980#issuecomment-71616505
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC produces non-deterministic library ids. The issue above occurred because a locally built library was assign an ID that differs from the one generated on Hydry, and now packages that refer to the Hydra-built library cannot link the one that was compiled locally even though the two builds are, for all practical purposes, identical and have the same Nix store path. It sucks, but there's nothing we can do about it in Nix; this has to be fixed in GHC (and apparently 7.10.1 fixes or at least alleviates the problem).
