From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 15 Nov 2026 21:27:59 +0000
Message-ID: <553364.rc4580311773@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4580311773
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115212759.Ggjyrmegd6tZewjjzPW5wzwSqXUY88Z9olFtbkQkgZg@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +                ]
> +                ++ optional (doc.description == null) "description"
> +              )
> +              // tRes.schema
> +              // optionalAttrs (opt ? default && isJsonValue opt.default) { default = opt.default; }
> +              // optionalAttrs (doc ? default) { defaultText = doc.default; }
> +              // {
> +                nixType = doc.type;

i believe these nix-y keywords like `nixType`, `declarations`, `internal`, `visible`, and `defaultText`, would not be considered a valid keyword in JSON Schema - tho you _could_ have a [`x-*`-prefixed annotation](https://json-schema.org/blog/posts/custom-annotations-will-continue), which could then reference a custom-defined (`$defs`) JSON Schema object type containing those keywords.
