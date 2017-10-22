From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.dpdgraph: remove support for coq 8.7
Date: Sun, 22 Oct 2017 21:59:13 +0000
Message-ID: <30698.c338512525@nixpkgs.nixlore.dev>
In-Reply-To: <30698@nixpkgs.nixlore.dev>
References: <30698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30698#issuecomment-338512525
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Evaluation errors are indeed much better that build failures.

However, there should be a clean mechanism to properly declare what packages are available for which versions of Coq. Here is a rough suggestion.

Each Coq package comes with a `meta.compatibleCoqVersions` attribute (name subject to bike-shedding) which is a function (defaults to `_: true`) which takes as argument a version of Coq and returns whether this package is compatible with said version of Coq.

Then the result of `mkCoqPackages` is filtered (as in `lib.filterAttrsRecursive`) to keep only compatible packages.

Any thoughts?
