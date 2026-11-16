From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 12:11:06 +0000
Message-ID: <553364.rc4585538903@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585538903
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116121106._ODqSX56ET0b6z3IdMfTSsgDK0YNWhDUn0A7bDK03Io@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +          in
> +          {
> +            schema = {
> +              type = "object";
> +              inherit properties;
> +            }
> +            // optionalAttrs (req != [ ]) {
> +              required = req;

this marks each `attrTag` branch as required, rather than reconciling them by `oneOf`
