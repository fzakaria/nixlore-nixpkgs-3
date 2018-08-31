From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary cache for interpreted languages packages
Date: Fri, 31 Aug 2018 09:00:03 +0000
Message-ID: <45849.c417600818@nixpkgs.nixlore.dev>
In-Reply-To: <45849@nixpkgs.nixlore.dev>
References: <45849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45849#issuecomment-417600818
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: I think we should consider extending the set.

Current evaluation times: `trunk` jobset is fairly fast now (100&ndash;250 s typically), `trunk-combined` is a bit worse but still bearable (1000&ndash;2000), /cc @edolstra but it seems still OK to me.  The OS/test part seem worst, so the impact probably won't be large.  The Borg bot might actually feel this the most on CPU and RAM, /cc @grahamc, but we would be getting better coverage of its checks in exchange.  `nix-env -qa` also might be affected, but that doesn't seem an important use case, and we can differentiate anyway if need be (`.recurseForDerivations` vs. `.recurseForRelease`).

For builders themselves, `x86_64-linux` certainly can sustain significantly more builds, but on the whole I'd expect _building_ those sets to be cheap.

Some of the sets have returned in the meantime, e.g. `python27Packages`, `python36Packages`, `ocamlPackages`, four variants of `perl5??Packages`, so I guess it will be about considering particular cases.


BTW, *evaluation* was the problem according to the commit message, and that's unrelated to the epyc machine.
