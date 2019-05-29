From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dedup: 1.0 -> 2.0
Date: Wed, 29 May 2019 06:33:25 +0000
Message-ID: <62199.rc288411450@nixpkgs.nixlore.dev>
In-Reply-To: <62199.patch.63fd414b6e94@nixpkgs.nixlore.dev>
References: <62199@nixpkgs.nixlore.dev> <62199.patch.63fd414b6e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62199#discussion_r288411450
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/dedup/default.nix b/pkgs/tools/backup/dedup/default.nix
> @@ -1,24 +1,29 @@
> [...]
> +
> +  doCheck = true;
> +
> +  checkInputs = [ coreutils gawk ];
> +  checkTarget = "test";
>  
>    meta = with stdenv.lib; {
>      description = "data deduplication program";

According to CONTRIBUTING this needs to be capitalized.
