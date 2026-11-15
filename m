From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 15 Nov 2026 23:03:26 +0000
Message-ID: <553364.rc4580645815@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4580645815
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115230326.J298iaDSyrDJBaNjfmzLRHHR2bAzD8oZZMiFQCJFj6w@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +    ];
> +    assert isBool xExtensions;
> +    options:
> +    let
> +      ext = name: if xExtensions then "x-${name}" else name;
> +      nonStandardKeys = [
> +        "type"
> +        "default"

note that nix `default` and `example` can use `lib.literalMD` / `lib.literalExpression`, which make for metadata potentially relevant to retain for purposes of rendering, highlighting if not further for escaping, or conversion to JSON to propagate thru form (sub-)fields, potentially
