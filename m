From: "magistau" <magistau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Sat, 26 Dec 2026 22:07:53 +0000
Message-ID: <432632.rc5063039317@nixpkgs.nixlore.dev>
In-Reply-To: <432632.patch.6fd9e86be4d4@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev> <432632.patch.6fd9e86be4d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r5063039317
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226220753.2yJFDF6Arg4A6EdCghHKbRoh-RFGGDP7xrFxTwo66K0@z>

> diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
> @@ -86,15 +101,87 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +              if "text" in o:
> +                  t = o["text"]
> +                  text += "".join(t) if isinstance(t, list) else t
> +              if "data" in o:
> +                  for v in o["data"].values():
> +                      text += "".join(v) if isinstance(v, list) else str(v)
> +          assert "5" in text, outputs
> +          PY

This is probably better done in a separate file such as `pkgs/by-name/ev/evcxr/test.py`.
