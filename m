From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 11:50:02 +0000
Message-ID: <553364.rc4585337928@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585337928
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116115002.skS62m0hNgPqRRq_ikwNyVvvOlaaNEKDWZCvi_1G1Do@z>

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

defaults involving nix metadata like priorities or `_type = override;` may leak into the JSON Schema default this way
