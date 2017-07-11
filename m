From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Tue, 11 Jul 2017 16:37:56 +0000
Message-ID: <27196.c314501820@nixpkgs.nixlore.dev>
In-Reply-To: <27196@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#issuecomment-314501820
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two leftover packages failing related to this change:

(1) ghcjs: for this @cleverca22 suggests we just disable doc splitting as ghcjs created a reference cycle (bug in the code)

(2) git-annex fails with

```

builder for ‘/nix/store/yx4hgnmdbs8fhl0lsr3c2gxnlaiwain1-git-annex-6.20170520.drv’ failed to produce output path ‘/nix/store/396fwi9lp7yjdk0idqscrhpmcsb5x58k-git-annex-6.20170520-data’
```
