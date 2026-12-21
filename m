From: "Shangshui0302" <Shangshui0302@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strata: init at 1.5.0
Date: Mon, 21 Dec 2026 11:10:38 +0000
Message-ID: <570118.c7910107095@nixpkgs.nixlore.dev>
In-Reply-To: <570118@nixpkgs.nixlore.dev>
References: <570118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570118#issuecomment-7910107095
X-GitHub-Login: Shangshui0302
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221111038.bBpmXTXF_t8vNUZbSAKoPc4m-DwUUSElh-pelvVWM-M@z>

Thanks for the review, @zendo!

I had frozen this PR at `1.2.1` to keep the green CI and @sheeeng's `nixpkgs-review` results on `48e7d6d` valid while waiting for the stale "Changes requested" review to be cleared.

Given the jump to `v1.5.0` (including the move from GTK4 to Rune), I'll go ahead and update this PR to `v1.5.0` instead. I'll also align the derivation more closely with upstream's `package.nix` and drop the three test-only patches in favor of `doCheck = false;` (keeping nixpkgs-specific requirements where needed, e.g., avoiding `allowBuiltinFetchGit`).
