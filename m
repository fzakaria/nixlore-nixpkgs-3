From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Fri, 24 May 2019 06:58:41 +0000
Message-ID: <61760.c495495732@nixpkgs.nixlore.dev>
In-Reply-To: <61760@nixpkgs.nixlore.dev>
References: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-495495732
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately @abbradar hasn't been around anymore lately, and I don't think anyone else maintains those expressions, nor really knows how Bazel works.

Bazel attempts to fetch and install https://github.com/bazelbuild/rules_closure. Our `buildBazelPackage` function has an attribute, `fetchAttrs`, which is fixed-output derivation; there's a fetcher that fetches everything needed, and puts it in an output and verifies it against a hash. These components should also be fetched, but if I understand correctly, this `rules_closure` is not just a package, it actually provides Bazel expressions and thus works similar as our `builtins.fetchTarball` and `builtins.fetchGit`.
