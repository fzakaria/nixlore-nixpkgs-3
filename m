From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: install desktop file and pixmaps
Date: Fri, 01 Nov 2019 16:13:09 +0000
Message-ID: <72418.rc341643738@nixpkgs.nixlore.dev>
In-Reply-To: <72418.patch.ad9b68ca0403@nixpkgs.nixlore.dev>
References: <72418@nixpkgs.nixlore.dev> <72418.patch.ad9b68ca0403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72418#discussion_r341643738
X-GitHub-Login: jb55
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

why was this changed to the github repo? I would prefer if we stuck to the tarballs signed with the bitcoin release key.
