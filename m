From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.options: add `optionToDoc`
Date: Fri, 01 Jan 2027 13:35:31 +0000
Message-ID: <553364.rc5116802938@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580378637@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580378637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5116802938
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101133531.Q-NSevnI5hwTKCzZI-lWwxd2OabrACxLKKsayyJBUig@z>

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

> `optionToDocItem` preserves `example` for backwards-compat with `optionAttrSetToDocList`

did you validate this as JSON Schema? because i [don't see such a keyword](https://json-schema.org/understanding-json-schema/keywords#examples).

> `examples = [ opt.example ]` is emitted when it's a valid JSON value

arguably, this decision opts to refrain from offering certain info from the fields recognized by downstream tooling. that makes me wonder then: why? nor the commit nor the comment here seem to explain how the decision matches the stated goals.

(the spec [states](https://json-schema.org/draft/2020-12/json-schema-validation#name-examples) "It is RECOMMENDED that these values be valid against the associated schema", so downstream software may not necessarily presume it validates.)
