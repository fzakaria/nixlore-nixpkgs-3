From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Thu, 18 Nov 2021 18:39:37 +0000
Message-ID: <83474.rc752523648@nixpkgs.nixlore.dev>
In-Reply-To: <83474.patch.b2f866b5078d@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev> <83474.patch.b2f866b5078d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r752523648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/acme-dns/default.nix b/pkgs/servers/dns/acme-dns/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = {
> +    description = "Limited DNS server to handle ACME DNS challenges easily and securely";
> +    inherit (src.meta) homepage;
> +    changelog = "${meta.homepage}/blob/v${version}/README.md#changelog";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ emily ];
> +    platforms = lib.platforms.all;

This is not required to be set and actually wrong. Go is only available on linux and darwin and duplicating that is not required.
