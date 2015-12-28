From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages documentation recursive dependency example simplification
Date: Mon, 28 Dec 2015 20:57:22 +0000
Message-ID: <11101.c167654636@nixpkgs.nixlore.dev>
In-Reply-To: <11101@nixpkgs.nixlore.dev>
References: <11101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11101#issuecomment-167654636
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have mixed feelings about this change. When I show `packageOverrides` configurations to anyone, I always include the `super: let self = super.pkgs; in { ... }` idiom to advertise the fact that overrides have access to both `self` and `super`. People need to be aware of that, IMHO, and it's not obvious unless someone tells you (or shows you). In the same spirit, I always use that code snippet in the Haskell documentation, too, just because this feels like the right way to structure your overrides.

On the other hand, I realize that the code examples from the manual actually don't need to distinguish between `self` and `super` and thus are unnecessarily complicated.

How about the following compromise: personally, I won't make the change outlined above, but if anyone submits a PR for it, then I'll merge it.
