From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meson: Clean up build and infra
Date: Tue, 28 Apr 2020 04:19:16 +0000
Message-ID: <86080.rc416314880@nixpkgs.nixlore.dev>
In-Reply-To: <86080.rc415888241@nixpkgs.nixlore.dev>
References: <86080@nixpkgs.nixlore.dev> <86080.rc415888241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86080#discussion_r416314880
X-GitHub-Login: Ericson2314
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

Well, it was what was there so I rather change separately, but I do agree. Didn't you make a thing just for this sort of thing?
