From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sat, 19 Aug 2017 14:09:40 +0000
Message-ID: <27319.c323525348@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-323525348
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with @ElvishJerricco's conclusion that `override` and `extend` need to be unified in such a way that one doesn't clobber the other.

> `override` and `extend` should compose.

No, there should not be any need for that. If there is such a need, this is a problem related to the way these packages sets are made, and I highly prefer to converge toward a uniform way of writing packages than inventing new way to get around every time.

My take is that this issue is solving the wrong problem.  `extend` are working at the top-level and this should never interfere with `override`.  If you use `extend` within an attribute of a package set (`hackellPackages` for example) then you are doing it wrong.

The `extend` function should be used around a package set, and not within a package set, like the staging mechanism of Nixpkgs do.

The  `override` functions are within the package set, and using the fix-point provided around the package set, and there is no conflict this way.

If anybody needs guidance to fix `haskellPackages` set I can help with that, but from my point of view these changes are not the right answer, and we should not accept these.

Basically, what I am asking is that the haskell packages to be converted into an overlay which does not make use of `extend` within a package set. Around, yes, but not inside!
