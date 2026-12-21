From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskopen: 2.0.3 -> 2.0.3-unstable-2026-05-21
Date: Mon, 21 Dec 2026 15:06:43 +0000
Message-ID: <604436.c7916581591@nixpkgs.nixlore.dev>
In-Reply-To: <604436@nixpkgs.nixlore.dev>
References: <604436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604436#issuecomment-7916581591
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221150643.iW20Got4ZRNlWmIsjckiyOrfSsGGE-3Q5nvoO4RE1aA@z>

>  we used nim_lk  because nix build use network isolation

Yes, we have to retrieve dependencies with nix, a lockfile generated with `nim_lk` being the simplest way to do so for nim.

>  makefile build used nimble setup which requires network access and doesn't work 

Previously, the makefile worked because it did not contain a `nimble setup` : the `taskopen` project had no dependencies.

> and manually replicated steps from source's makefile

I choosed to replicate the makefile steps for script and man  to have less "custom" steps for `buildNimPackage` but we could also choose to patch the makefile.
