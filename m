From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: install desktop file and pixmaps
Date: Fri, 01 Nov 2019 16:31:01 +0000
Message-ID: <72418.rc341650832@nixpkgs.nixlore.dev>
In-Reply-To: <72418.rc341643738@nixpkgs.nixlore.dev>
References: <72418@nixpkgs.nixlore.dev> <72418.rc341643738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72418#discussion_r341650832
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

I had to switch source from one on bitcoin.org to github, as distributed package does not include pixmaps. This is also something that archlinux uses.
