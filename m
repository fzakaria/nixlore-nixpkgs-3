From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Sun, 17 May 2020 02:51:01 +0000
Message-ID: <84985.c629734784@nixpkgs.nixlore.dev>
In-Reply-To: <84985@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#issuecomment-629734784
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was sort of fixed in https://github.com/NixOS/nixpkgs/pull/87881, but the following comment from @Infinisil was never addressed:

> I think a proper fix for this would be to only link libraries to $out/lib/links that have non-colliding names, while leaving the others in the dynamic-library-dirs of each individual package.

I'm going to go ahead and close this PR, since it was sort of fixed in #87881, but if anyone wants to pick it up and fix it as recommended by @Infinisil, please send another PR.
