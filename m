From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Expose haskell and system build inputs.
Date: Sun, 30 Apr 2017 17:35:52 +0000
Message-ID: <24710.r35521488@nixpkgs.nixlore.dev>
In-Reply-To: <24710@nixpkgs.nixlore.dev>
References: <24710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24710#pullrequestreview-35521488
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like the notion of the generic builder exporting its inputs as output. It feels wrong and unnecessary considering the fact that those values are readily available without running the generic builder, i.e. one can simply override any package's `mkDerivation` with a function that composes and returns the desired `haskellBuildInput`, and such a function could live in `haskell.lib` and be re-usable for all kind of purposes --- including re-use by the generic builder. IMHO, that'd be a far superior approach.
