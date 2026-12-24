From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/update-typst-packages: various improvements
Date: Thu, 24 Dec 2026 22:02:19 +0000
Message-ID: <596281.c8047616732@nixpkgs.nixlore.dev>
In-Reply-To: <596281@nixpkgs.nixlore.dev>
References: <596281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596281#issuecomment-8047616732
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cherrypiejam That cycle is one of the reasons this PR exists as it broke nixpkgs eval during the last package set update. [#595040 (comment)](https://github.com/NixOS/nixpkgs/pull/595040#issuecomment-7296922864)

Yes what I meant was that we should skip these packages because they are not going to be usable whatsoever as Typst doesn't support lazy eval. Making it a hard fault would make us to either wait for the upstream to fix it or manually fix it.

PS: looks like this cyclic dependency is a false positive due to how we extract dependencies. `zettyp-core_0_1_0 -> zettyp-lsp_0_1_0` path is from `zettyp-core_0_1_0`'s template dir, which the script scans regardless. This means that we still need to parse the package's `typst.toml` and exclude its template dir.
