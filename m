From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 08 Aug 2017 10:55:44 +0000
Message-ID: <28029.rc131880965@nixpkgs.nixlore.dev>
In-Reply-To: <28029.rc131836679@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.rc131836679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r131880965
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -52,6 +52,22 @@ rec {
> [...]
> +
> +      hardeningDisable =
> +        let val  = attrs.hardeningDisable or [ ];
> +        in if builtins.isList val then val else [ val ];
> +
> +      hardeningEnable =
> +        let val = attrs.hardeningEnable or [ ];
> +        in if builtins.isList val then val else [ val ];

Nice find, thanks! I'll make that change shortly-ish.
