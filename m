From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Mon, 14 Dec 2026 21:45:24 +0000
Message-ID: <560364.r6340170624@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#pullrequestreview-6340170624
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm! I'm not a maintainer, but would love to get this in

Here's a quick review from ChatGPT, fwiw:

>Given how tiny these files are, I would modify #560364 to:
>- Keep fetchPypi and the two fetchurl calls.
>- Move preCheck into the main derivation.
>- Remove disabledTestPaths.
>- Remove passthru.tests.full and the associated override.
>This would combine the fetching efficiency of #560364 with the default test coverage of #520196 while simplifying the code.
>
>It's particularly worth doing because the excluded tests cover core reader functionality and CRC validation. Furthermore, Hydra and nixpkgs-review don't ordinarily run passthru.tests automatically.

Reviewed-by: benmccann <benmccann@users.noreply.github.com>
