From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_11: 11.27.0 -> 11.29.1
Date: Wed, 23 Dec 2026 15:33:09 +0000
Message-ID: <604673.c7998432700@nixpkgs.nixlore.dev>
In-Reply-To: <604673@nixpkgs.nixlore.dev>
References: <604673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604673#issuecomment-7998432700
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223153309.YXyvn9n_I5_xto54OK4QVaLTllrm1MbXd2-iPvI7vao@z>

> We could make a new pnpm_11_29_1 attribute that can be safely backported without changing the default pnpm_11 attribute, migrate most packages to it and mark the old pnpm 11 insecure.

If we don't think we can get `fetchPnpmCache` merged soon, I agree. Otherwise, I'd rather have a `pnpm_XX_latest` that actually gets updated and that we can use with `fetchPnpmCache` (both in-tree and out-of-tree). I don't want to have a million `pnpm_XX_XXXXX` packages, it doesn't make much sense.

We can also just have a `pnpm_XX_latest` package on stable that has no breaking changes policy and just gets updated all the time, which I think we had on 26.05.
