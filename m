From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_11: 11.27.0 -> 11.29.1
Date: Wed, 23 Dec 2026 12:39:04 +0000
Message-ID: <604673.r6479337950@nixpkgs.nixlore.dev>
In-Reply-To: <604673@nixpkgs.nixlore.dev>
References: <604673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604673#pullrequestreview-6479337950
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223123904.QEDB4dD0Kk4bRRrkkZX1Ps092Kcs15TIrHZuA9a4dYc@z>

Overall this looks good to me.

I checked the failures in https://github.com/NixOS/nixpkgs/pull/604673#issuecomment-7883617387, the ones that don't happen on master are fixed by pinning to old versions (or bumping in case of `gitify`).

I'm not sure whether to backport this, as the update broke approximately 16/98 packages.
We could make a new `pnpm_11_29_1` attribute that can be safely backported without changing the default `pnpm_11` attribute, migrate most packages to it and mark the old pnpm 11 insecure..

Nit: 4e993598d5785da409a84565a62e33edc5768323 could be split into other commits for the `NIXPKGS_PNPM_FETCHER_VERSION` env var introduction (+ the related test change), and another for formatting+style changes of the ts files, so the main change is easily visible.
