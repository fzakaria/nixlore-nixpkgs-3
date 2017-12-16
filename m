From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tidy up the Coq package sets
Date: Sat, 16 Dec 2017 13:32:23 +0000
Message-ID: <32737.c352183817@nixpkgs.nixlore.dev>
In-Reply-To: <32737@nixpkgs.nixlore.dev>
References: <32737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32737#issuecomment-352183817
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me. And I've done some testing under NixOS (with sandboxing).

Given that the predicate is applied to the `coq-version` attribute, I would rather prefer a definition of the form `compatibleCoqVersions = v: builtins.elem v [ "8.6" "8.7" ];` that has IMO the advantage of being explicit.

I suppose that what grahamcofborg-eval-check-meta shows is that this information should not be in the `meta` attribute set.
