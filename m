From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Gramps Web packages
Date: Mon, 19 Oct 2026 08:59:10 +0000
Message-ID: <566475.rc4311995482@nixpkgs.nixlore.dev>
In-Reply-To: <566475.rc4103420878@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.rc4103420878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4311995482
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019085910.vyMrbEPAGVDvIxInq517QsjoShuGkjbR6gCTb69agPc@z>

> diff --git a/pkgs/development/python-modules/gedcom7/default.nix b/pkgs/development/python-modules/gedcom7/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "gedcom7" ];
> +
> +  meta = {
> +    description = "GEDCOM 7 parser and serializer for Python";
> +    homepage = "https://github.com/DavidMStraub/python-gedcom7";
> +    changelog = "https://github.com/DavidMStraub/python-gedcom7/releases/tag/v${finalAttrs.version}";

From that issue though:

> For URLs like [https://github.com/eslint/eslint/releases/tag/${finalAttrs.src.tag}](https://github.com/eslint/eslint/releases/tag/v10.5.0), your proposed code is not correct: it has to be a tag; a rev will not work.

So we'd need a tag anyway. If someone is overriding to a rev they should also correct the changelog url because it'll straight up 404 or if they don't care just set it to empty string :slightly_smiling_face:
