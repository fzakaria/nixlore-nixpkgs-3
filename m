From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Sat, 29 Dec 2018 23:26:47 +0000
Message-ID: <53043.rc244518822@nixpkgs.nixlore.dev>
In-Reply-To: <53043.patch.abf60791e2bd@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev> <53043.patch.abf60791e2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#discussion_r244518822
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
> @@ -0,0 +1,309 @@
> [...]
> +        ${concatMapStringsSep "\n" (dns:
> +          "DNS = ${dns}"
> +        ) values.dns}
> +        '' +
> +        optionalString (values.table != null) "Table = ${values.table}\n" +
> +        optionalString (values.mtu != null) "MTU = ${values.mtu}\n" +
> +        optionalString (values.privateKey != null) "PrivateKey = ${values.privateKey}\n" +
> +        optionalString (values.listenPort != null) "ListenPort = ${values.listenPort}\n" +

This should be `toString values.listenPort`
