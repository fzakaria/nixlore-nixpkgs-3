From: "calvertvl" <calvertvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltris: init at 1.0.19
Date: Fri, 16 Jun 2017 18:20:08 +0000
Message-ID: <26652.c309098453@nixpkgs.nixlore.dev>
In-Reply-To: <26652@nixpkgs.nixlore.dev>
References: <26652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26652#issuecomment-309098453
X-GitHub-Login: calvertvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd strongly suggest setting up the GCC5 patch that is in the (unreleased) upstream tree and using that (and building against the latest GCC), or bugging the lgames project to cut a new release for ltris.

Here's the pointer to the lgames commit in question that fixes the GCC build: https://sourceforge.net/p/lgames/code/164/

If you can find a retrievable patch (as opposed to the SourceForge HTML uselessness), then that could be added to the patches list instead of adding one to the tree.

If you leave it as building against GCC49 or add the patch, make sure you comment in the derivation as to why this deviates from normal practice so that a well-meaning update doesn't break it later.
