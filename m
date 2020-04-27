From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meson: Clean up build and infra
Date: Mon, 27 Apr 2020 14:55:50 +0000
Message-ID: <86080.rc415884479@nixpkgs.nixlore.dev>
In-Reply-To: <86080.patch.8245230753d2@nixpkgs.nixlore.dev>
References: <86080@nixpkgs.nixlore.dev> <86080.patch.8245230753d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86080#discussion_r415884479
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -252,6 +253,41 @@ in rec {
> [...]
> +            cpuFamilies = {
> +              aarch64  = "aarch64";
> +              armv5tel = "arm";
> +              armv6l   = "arm";
> +              armv7l   = "arm";
> +              i686     = "x86";
> +              x86_64   = "x86_64";
> +            };

I think this should default to the cpu.name when none match.
