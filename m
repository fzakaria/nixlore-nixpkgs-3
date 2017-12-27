From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "haskellPackages.{SC,sc}alendar: nullify to fix ofborg eval"
Date: Wed, 27 Dec 2017 22:46:01 +0000
Message-ID: <33089.c354189364@nixpkgs.nixlore.dev>
In-Reply-To: <33089@nixpkgs.nixlore.dev>
References: <33089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33089#issuecomment-354189364
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @vcunat, the package is broken *because* it doesn't evaluate properly. That's the whole point of marking it broken. If it would evaluate, then I would not set `meta.broken = true` for it.

There are other possible motivations, e.g. avoid rebuilds for Hydra (or users) that are very likely to fail anyway (think _Zero Hydra Failures_), and for documentation of the state.
