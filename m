From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 10:34:04 +0000
Message-ID: <553364.rc4584625027@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4584625027
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116103404.ePyreCRf0-fcRAMlpmiPyMQnLMnc1PXCthS8GQBxpqY@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +        }
> +      else
> +        base;
> +
> +  typeToSchema = typeToSchema' [ ];
> +
> +  /**
> +    Generate documentation template as a JSON Schema compatible attribute set preserving module option structure.

it would be good to validate the claim of JSON Schema compliance using say [ajv](https://ajv.js.org/). [JSON-Schema-Test-Suite](https://github.com/json-schema-org/JSON-Schema-Test-Suite), and probably a bunch of test coverage for the various possible nix options out there.
