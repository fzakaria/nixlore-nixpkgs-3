From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 11:47:54 +0000
Message-ID: <553364.rc4585319000@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.f31d27db37a8@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.f31d27db37a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585319000
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116114754.lXAviNhg3m1UaRNfI6BHdqFY4m_lCz7b7SqhyXLoDBU@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +          doc: subDocs: opt:
>            let
> -            ss = opt.type.getSubOptions opt.loc;
> +            tRes = typeToSchema' [ ] opt.type subDocs;
> +            schema =
> +              removeAttrs doc (nonStandardKeys ++ optional (doc.description == null) "description")
> +              // tRes.schema
> +              // optionalAttrs (opt ? default && isJsonValue opt.default) { default = opt.default; }

has this taken into account [implicit defaults](https://github.com/NixOS/nixpkgs/pull/500104)?
