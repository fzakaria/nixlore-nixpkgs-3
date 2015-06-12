From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] gmp6: Fix build on ARM
Date: Fri, 12 Jun 2015 14:47:59 +0000
Message-ID: <8307.c111516556@nixpkgs.nixlore.dev>
In-Reply-To: <8307@nixpkgs.nixlore.dev>
References: <8307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8307#issuecomment-111516556
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `config.guess` that looks at the build system CPU here is specific to gmp, so it'd probably not be worth it.

Apparently on a closer look, `"--enable-fat"`, which we already pass, should avoid impurities on x86.
Though at least the configure output still lists a different 'Host type' between my VM and hydra (`coreisbr-pc-linux-gnu` vs `k10-pc-linux-gnu`), maybe that can still leak somewhere.
