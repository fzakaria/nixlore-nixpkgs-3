From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git}: update
Date: Sun, 06 Dec 2026 13:18:13 +0000
Message-ID: <598119.rc4816930763@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.1e18482119a9@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.1e18482119a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816930763
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206131813.VpUHn6ci9VlGYMVEUadF3GELFSLVs-3f8LsHvlzKQao@z>

> diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
> @@ -1,35 +1,39 @@
> [...]
> +    hash = "sha256-5NLzT0l/yCYcOIcI9Eu3CFgSzGriTzwqxFCGoRIRvlE=";
>    };
>  
> -  cargoHash = "sha256-/9/nTqCRi74TMToWQjtnnzQ8en+nqKT8gUipNcHTxvs=";
> +  cargoHash = "sha256-tINrQwhwfvitTaZg9BQY83ZyKWn05nHxnQdVZlSl3gY=";
> +
> +  # no backend features upstream, use OpenSSL for PQC support
> +  cargoPatches = [ ./openssl-backend.patch ];

Same here regarding the patch maintenance and upstreaming it.
