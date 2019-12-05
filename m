From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Thu, 05 Dec 2019 06:38:25 +0000
Message-ID: <75031.c561993449@nixpkgs.nixlore.dev>
In-Reply-To: <75031@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-561993449
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar Very relevant issue indeed! While this PR doesn't change that behavior, it does allow you to turn it off for specific submodules by replacing `types.submodule` with `types.fullSubmodule {}` (it uses `configDefault = false` by default).

This `configDefault` behavior transforms all `submodule = value` assignments (with a non-function `value`) to `submodule.config = value`. This is necessary (unfortunately) because there exist many options named `config`: If this wasn't done you'd have to do `submodule.config.config = value` to set a `config` option in the submodule.
