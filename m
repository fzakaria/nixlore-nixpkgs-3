From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Fri, 01 Jan 2027 14:40:54 +0000
Message-ID: <553364.rc5117109239@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585337928@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585337928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5117109239
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101144054.XfBJEcKybnD9qkkZR3D77tjgHa-DG5y3I73GVgQuB5E@z>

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

thanks. let's mark this thread as resolved then.
