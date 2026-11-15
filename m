From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 15 Nov 2026 21:39:21 +0000
Message-ID: <553364.rc4580351197@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4580351197
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115213921.-ByprJJfLGI2e-Vkn6X0dSw1hzUolwob4zVJu5xL8O8@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +                type = "integer";
> +              }
> +              // optionalAttrs (all isBool vals) {
> +                type = "boolean";
> +              }
>              )
> +          else if name == "nullor" then
> +            combineAnyOf [

note that, while this may serve as a naive implementation, JSON Schema in fact allows for `type` to be specified [as a list](https://json-schema.org/draft/2020-12/json-schema-core#name-assertions-and-instance-pri), which should allow for a more elegant route particularly in the case of nix's `nullOr` (in other cases it may work as well, but you might need to reconcile the branches)
