From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.dpdgraph: remove support for coq 8.7
Date: Tue, 24 Oct 2017 10:46:07 +0000
Message-ID: <30698.c338950341@nixpkgs.nixlore.dev>
In-Reply-To: <30698@nixpkgs.nixlore.dev>
References: <30698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30698#issuecomment-338950341
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather filter the set of available packages during the fixpoint computation (i.e. in the definition of `mkCoqPackages`).

Concerning your example, Théo, you can use a single lookup in an attribute-set instead of a long chain of if-then-else with equality checks. You can use the `?` operator to check whether a set has a particular attribute to throw an appropriate error message. That being said, resorting to evaluation errors does not appear to me as a good solution; in particular it is difficult to (automatically) distinguish between errors that are there by design from simple mistakes.
