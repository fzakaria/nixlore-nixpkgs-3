From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 15 Nov 2026 21:46:42 +0000
Message-ID: <553364.rc4580378637@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4580378637
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115214642.u5vWK-z71js3HnCDZUy4QoiLBmo5StfFhuHXeFs4BHQ@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +      declarations = filter (x: x != unknownModule) opt.declarations;
> +      internal = opt.internal or false;
> +      visible = if isBool visible then visible else visible == "shallow";
> +      readOnly = opt.readOnly or false;
> +      type = opt.type.description or "unspecified";
> +    }
> +    // optionalAttrs (opt ? example) {
> +      example = lib.addErrorContext "while evaluating the example of option `${name}`" (

i guess this code is reused with the existing functions, but note that JSON Schema actually offers an [`examples` keyword](https://www.learnjsonschema.com/2020-12/meta-data/examples/)
