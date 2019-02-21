From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: introduce and use `dontRecurseIntoAttrs`
Date: Thu, 21 Feb 2019 00:41:20 +0000
Message-ID: <56105.c465814628@nixpkgs.nixlore.dev>
In-Reply-To: <56105@nixpkgs.nixlore.dev>
References: <56105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56105#issuecomment-465814628
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to have documentation on when one would expect to use `dontRecurseIntoAttrs`? What are the main use case?

Not necessarily asking the documentation in the contribution, but at least comments to the PR explaining, so it can be referenced for future documentation.

I think it's easier to grok by looking at #45841, where `nodePackages` has `recurseIntoAttrsMaybe "nodePackages" nodePackages_8_x;`, while all the version-specific attrsets have `dontRecurseIntoAttrs`, so they're not counted as many times as there are versioned sets, for the metrics, right? Any other uses? Does @Ma27's request makes sense here?

Thanks!
