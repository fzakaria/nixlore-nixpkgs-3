From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: install desktop file and pixmaps
Date: Tue, 05 Nov 2019 09:51:57 +0000
Message-ID: <72418.rc342468399@nixpkgs.nixlore.dev>
In-Reply-To: <72418.rc341643738@nixpkgs.nixlore.dev>
References: <72418@nixpkgs.nixlore.dev> <72418.rc341643738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72418#discussion_r342468399
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -1,17 +1,27 @@
> [...]
> +  packaging = fetchFromGitHub {
> +    owner = "bitcoin-core";
> +    repo = "packaging";
> +    rev = "a48094dca1113fb6096768993d1b80d1a4ab5871";
> +    sha256 = "0kkbpw4kcxffdik35vvf35vdkcpjfacj1m6vxr73v4f1fzw1kx9m";
> +  };
> +
> +  src = fetchFromGitHub {

Agreed, i also made downloads optional only if `withGui` is true, so it should only affect `bitcoin` package and not `bitcoind`
