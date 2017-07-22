From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sat, 22 Jul 2017 17:30:22 +0000
Message-ID: <27319.c317198345@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-317198345
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand correctly, you are saying that you want to add another fix-point because people doing override out-side of Nixpkgs cannot get their overriden packages used as input of other haskell packages because they are taken out of self, and not whatever overriden set they end-up with?

No. When you use `haskellPackages.extend`, it returns the result from *before* `makeOverridable` gets to add its overrides back in. Thus you cannot chain `override` and `extend` arbitrarily, as `extend` will cease your ability to `override`. This incompatibility is inherent in the layered fixed point design. It can only be solved by unifying the concept of `extend` and `override`.

> So I have one question, is it possible or not to make an override in an overlay, and make it used as input of other haskell packages? If not, this is what we should be fixing then.

This is exactly what `extend` currently does. But as I said, this eliminates the ability to use `override`. This PR is the solution to that problem.
