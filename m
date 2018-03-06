From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Tue, 06 Mar 2018 21:06:13 +0000
Message-ID: <28029.rc172659520@nixpkgs.nixlore.dev>
In-Reply-To: <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev> <28029.patch.806edaa0a20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#discussion_r172659520
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -115,6 +115,19 @@ rec {
> [...]
>  
> +      defaultHardeningFlags = [
> +        "fortify" "stackprotector" "pic" "strictoverflow" "format" "relro" "bindnow"
> +      ];
> +
> +      hardeningDisable = lib.toList (attrs.hardeningDisable or [ ]);
> +
> +      hardeningEnable = lib.toList (attrs.hardeningEnable or [ ]);

These are already bound above :)
