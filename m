From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Epson network scanners
Date: Wed, 12 Jun 2019 18:46:16 +0000
Message-ID: <60568.rc293063728@nixpkgs.nixlore.dev>
In-Reply-To: <60568.patch.daaf9f387a86@nixpkgs.nixlore.dev>
References: <60568@nixpkgs.nixlore.dev> <60568.patch.daaf9f387a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60568#discussion_r293063728
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epkowa/default.nix b/pkgs/misc/drivers/epkowa/default.nix
> @@ -161,6 +161,33 @@ let plugins = {
> [...]
>    };
> +  network = stdenv.mkDerivation rec {
> +    pname = "iscan-nt-bundle";
> +    version = "1.0.0";
> +    ntPluginVersion = "1.1.1-1";
> +
> +    buildInputs = [ stdenv.cc.cc.lib ];
> +    nativeBuildInputs = [ autoPatchelfHook ];

If this works then, perhaps, other plugins could use this too.
