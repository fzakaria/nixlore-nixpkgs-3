From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Sat, 14 Sep 2019 21:40:22 +0000
Message-ID: <68020.rc324439055@nixpkgs.nixlore.dev>
In-Reply-To: <68020.rc322525357@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.rc322525357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r324439055
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
> @@ -27,15 +27,31 @@ let
> [...]
> +    scratch=$(mktemp -d -t tmp.XXXXXXXXXX)
> +    function finish {
> +      rm -rf "$scratch"
> +    }
> +    trap finish EXIT
> +
> +    input="${root-file-name}"
> +    output="$1"

As long as graham is fine with the change, a message has been added.

 * https://github.com/NixOS/nixpkgs/commit/d52120bc05ceee022a903432bd8a4e2964fb2a2e
