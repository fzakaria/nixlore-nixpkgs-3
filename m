From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Mon, 05 Oct 2026 12:55:00 +0000
Message-ID: <525946.rc4184193616@nixpkgs.nixlore.dev>
In-Reply-To: <525946.patch.5ad31e6b0be2@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev> <525946.patch.5ad31e6b0be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#discussion_r4184193616
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005125500.GvFAu_B9E07Jb-FkkazyV-PxPSJZqjO37mycYhHdPdk@z>

> diff --git a/nixos/tests/elk.nix b/nixos/tests/elk.nix
> @@ -103,14 +117,24 @@ let
> [...]
>                  };
>                };
>  
>                logstash = {
>                  enable = true;
>                  package = elk.logstash;
> +                # The NixOS module runs logstash as root, which logstash 8+
> +                # refuses by default.

is there a good reason for us to keep doing that?
