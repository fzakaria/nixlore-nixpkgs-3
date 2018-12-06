From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: init at 0.2.17
Date: Thu, 06 Dec 2018 11:17:58 +0000
Message-ID: <51569.rc239415290@nixpkgs.nixlore.dev>
In-Reply-To: <51569.patch.7eb700b9a6ba@nixpkgs.nixlore.dev>
References: <51569@nixpkgs.nixlore.dev> <51569.patch.7eb700b9a6ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51569#discussion_r239415290
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/polkadot/default.nix b/pkgs/applications/altcoins/polkadot/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  cargoSha256 = "0wwkaxqj2v5zach5xcqfzf6prc0gxy2v47janglp44xbxbx9xk08";
> +
> +  patches = [ ./patches/vendored-sources-0.2.patch ];
> +
> +  buildInputs = [ pkgconfig openssl openssl.dev ];
> +
> +  # No testing

This comment is redundant; a better comment would explain *why* testing is disabled.
