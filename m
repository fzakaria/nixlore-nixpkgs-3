From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meson: Clean up build and infra
Date: Mon, 27 Apr 2020 15:00:00 +0000
Message-ID: <86080.rc415888241@nixpkgs.nixlore.dev>
In-Reply-To: <86080.patch.8245230753d2@nixpkgs.nixlore.dev>
References: <86080@nixpkgs.nixlore.dev> <86080.patch.8245230753d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86080#discussion_r415888241
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -252,6 +253,41 @@ in rec {
> [...]
> +              armv6l   = "arm";
> +              armv7l   = "arm";
> +              i686     = "x86";
> +              x86_64   = "x86_64";
> +            };
> +            crossFile = builtins.toFile "cross-file.conf" (''
> +              [properties]
> +              needs_exe_wrapper = true

I don’t think we should set this.
