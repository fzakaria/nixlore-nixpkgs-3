From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sun, 23 Jul 2017 13:23:00 +0000
Message-ID: <27319.c317252855@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-317252855
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco There is no issue for using `override` in Nixpkgs, only in the Haskell packages because it is using these `extend` functions within Nixpkgs.

Would it be possible to replace the `extend` from Haskell by the `extend` used by Nixpkgs stages (overlays), thus using the `override` within the Nixpkgs fixpoint, instead of out-side Haskell packages fix-point? Basically making Haskell packages become an overlay within the Nixpkgs fix-point.
