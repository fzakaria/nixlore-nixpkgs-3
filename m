From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum-classic: init at 3.5.0
Date: Tue, 13 Jun 2017 19:42:20 +0000
Message-ID: <26551.rc121777604@nixpkgs.nixlore.dev>
In-Reply-To: <26551.patch.9e5ba80a211b@nixpkgs.nixlore.dev>
References: <26551@nixpkgs.nixlore.dev> <26551.patch.9e5ba80a211b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26551#discussion_r121777604
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/go-ethereum-classic/default.nix b/pkgs/applications/altcoins/go-ethereum-classic/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  rev = "402c1700fbefb9512e444b32fe12c2d674638ddb";
> +
> +  goPackagePath = "github.com/ethereumproject/go-ethereum";
> +  subPackages = [ "cmd/evm" "cmd/geth" ];
> +
> +  src = fetchgit {
> +    inherit rev;
> +    url = "https://github.com/ethereumproject/go-ethereum";

use `url = https://github.com/ethereumproject/go-ethereum;` instead of `string`
