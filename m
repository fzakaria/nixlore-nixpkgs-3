From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: disable format warnings
Date: Mon, 12 Jun 2017 07:26:34 +0000
Message-ID: <26514.rc121324115@nixpkgs.nixlore.dev>
In-Reply-To: <26514.patch.ca490a62906f@nixpkgs.nixlore.dev>
References: <26514@nixpkgs.nixlore.dev> <26514.patch.ca490a62906f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26514#discussion_r121324115
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -46,6 +46,8 @@ stdenv.mkDerivation rec {
>    # darwin build fails with format hardening since v7.12
>    hardeningDisable = stdenv.lib.optionals stdenv.isDarwin [ "format" ];
>  
> +  NIX_CFLAGS_COMPILE = "-Wno-format-nonliteral";

👍
