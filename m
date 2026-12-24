From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mgba: 0.10.5 -> 0.11.0
Date: Thu, 24 Dec 2026 06:28:40 +0000
Message-ID: <606794.rc5043020884@nixpkgs.nixlore.dev>
In-Reply-To: <606794.patch.d5105ff2afde@nixpkgs.nixlore.dev>
References: <606794@nixpkgs.nixlore.dev> <606794.patch.d5105ff2afde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606794#discussion_r5043020884
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mg/mgba/package.nix b/pkgs/by-name/mg/mgba/package.nix
> @@ -1,82 +1,79 @@
> [...]
>  
>    outputs = [
> -    "out"
>      "dev"
>      "doc"
>      "lib"
>      "man"
> +    "out"

sorting this alphabetically breaks `nix run`. It runs the dev output first. On master `out` is correctly selected
