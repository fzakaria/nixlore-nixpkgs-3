From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "haskellPackages.{SC,sc}alendar: nullify to fix ofborg eval"
Date: Wed, 27 Dec 2017 22:40:04 +0000
Message-ID: <33089.c354188318@nixpkgs.nixlore.dev>
In-Reply-To: <33089@nixpkgs.nixlore.dev>
References: <33089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33089#issuecomment-354188318
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strong opinion on this.  Use case: I think it's not that unreasonable to put `allowBroken = true;` into your config and still expect `nix-env -qa` etc. to work.  To me it feels that "hard" evaluation errors (`abort`, infinite cycle, etc.) should not happen unless you do something *very* wrong.  Throws are "soft" in this sense &ndash; they can be caught, they're filtered from `nix-env -qa`, etc.
