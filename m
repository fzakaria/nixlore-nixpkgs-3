From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pandoc-crossref: refactor disable tests for 0.3.2.1
Date: Wed, 19 Sep 2018 15:53:07 +0000
Message-ID: <46893.c422856408@nixpkgs.nixlore.dev>
In-Reply-To: <46893@nixpkgs.nixlore.dev>
References: <46893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46893#issuecomment-422856408
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peta the single test fails due to a newer minor version of pandoc being used by nix. The author stated that he has no intention of fixing the test for the release. Is configuration-common.nix the appropriate file to modify?

> Upstream tends to change LaTeX output between minor releases, sometimes significantly. Aside from covering test code in conditionals on Pandoc's version (which I won't do for obvious reasons), or removing those tests altogether (which I also don't want to do because despite being flaky, they're useful), there's nothing I can do really.
