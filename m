From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sat, 22 Jul 2017 10:29:44 +0000
Message-ID: <27319.c317174226@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-317174226
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp that's not really a general enough solution. Not all things live in a fixed point (not all things live in nixpkgs). Plus, if we relied on layering fixed points, we'll end up back with the original problem: using `override` will wipe any changes made via overlays, and generate inconsistency as the `self` passed in will still be the old self from before these new overrides but with those overlays applied. You can't layer the fixed points without losing consistency somewhere.
