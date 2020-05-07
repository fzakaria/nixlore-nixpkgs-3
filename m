From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] guix: init at 1.1.0
Date: Thu, 07 May 2020 17:52:10 +0000
Message-ID: <85463.rc421686219@nixpkgs.nixlore.dev>
In-Reply-To: <85463.patch.ea1769e05bb7@nixpkgs.nixlore.dev>
References: <85463@nixpkgs.nixlore.dev> <85463.patch.ea1769e05bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85463#discussion_r421686219
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/guix/default.nix b/pkgs/tools/package-management/guix/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +, storeDir ? null, stateDir ? null }:
> +
> +let
> +  guile-gnutls = (gnutls.override {
> +    inherit guile;
> +    guileBindings = true;
> +  }).overrideAttrs (attrs: {
> +    # Workaround until https://github.com/NixOS/nixpkgs/pull/80206 is allowed in

Lets get #80206 done first instead of adding workarounds here.
