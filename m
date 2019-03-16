From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: compose overrides
Date: Sat, 16 Mar 2019 14:17:33 +0000
Message-ID: <57545.c473534108@nixpkgs.nixlore.dev>
In-Reply-To: <57545@nixpkgs.nixlore.dev>
References: <57545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57545#issuecomment-473534108
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks @vaibhavsagar !

This improves one aspect of the situation, but not all of it.

The problem is that if a user has an overlay that uses `extend`, `override` doesn't even exist, and this will cause a bunch of nix tooling to misbehave because the cachix expression then fails to evaluate completely.

Arguably, this is not the fault of cachix at all, but the fact that `extend` is fundamentally broken, but it's still a really bad user experience. This is why I argued in the linked issue that in-tree packages maybe shouldn't use _either_ of `haskellPackages.override` and `haskellPackages.extend` but this definitely seems to be something we should discuss and come to a kind of consensus on.

I see two options:
(a) Disallow the use of  `haskellPackages.{override,extend}` in-tree because we might break user setups due to this.
(b) Allow the use of `haskellPackages.override` (never `extend`), and accept that this makes it impossible for users to use `extend.` Since `extend` is broken anyway, it's OK that users have to deal with rewriting their own overlays or changes.

If we converge on (a), this PR does not suffice. The expression will have to be rewritten to use neither of the haskellPackages mechanisms.

If we converge on (b), this PR suffices.

Thoughts?
