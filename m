From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Module system improvements
Date: Wed, 14 Sep 2022 12:39:02 +0000
Message-ID: <6794.c1246703594@nixpkgs.nixlore.dev>
In-Reply-To: <6794@nixpkgs.nixlore.dev>
References: <6794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6794#issuecomment-1246703594
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case we might simply make check-meta.nix aware of this by performing deeper checks.

I think doing the check manually (and correctly) in `check-meta.nix` is the way to go. Reverting this change 7 years later is not a good idea: I know from experience that properly type checking in Nix incurs a significant performance penalty, so I'd expect a revert to cause a very noticeable performance regression in the already slow module system. The typechecking limitation should probably be communicated better, but having parametrized types makes sense for documentation purposes.
