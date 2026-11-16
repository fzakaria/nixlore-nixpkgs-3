From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 12:13:23 +0000
Message-ID: <553364.rc4585559833@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585559833
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116121323.MiAg4ZG_kq39veY06hIy7St4G4iHoMIBjnVG-f-ZoKc@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> -              default =
> -                builtins.addErrorContext
> -                  "while evaluating the ${
> -                    if opt ? defaultText then "defaultText" else "default value"
> -                  } of option `${name}`"
> -                  (renderOptionValue (opt.defaultText or opt.default or opt.type.emptyValue.value));
> +              schema = (subDocs.schema or subDocs) // {
> +                additionalProperties = freeform;

note that if the submodule had no declared options, the emitted JSON Schema of `{ "additionalProperties": false }` would still allow scalar inputs
