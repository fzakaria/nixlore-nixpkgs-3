From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 12:00:44 +0000
Message-ID: <553364.rc4585443251@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585443251
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116120044.WCPILDY29_H5oVC6ClBUoxkEwsdzuFKMQO-8LsTMnLw@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +    seen: type: subDocs:
> +    let
> +      name = toLower (type.name or "");
> +      desc = type.description or (type.name or "");
> +      nested = type.nestedTypes or { };
> +      mkRef = desc: {
> +        schema = {
> +          "$ref" = "#/$defs/${escapeJsonPointer desc}";

fwiw, this causes collisions among distinct options with the same description
