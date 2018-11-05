From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add support for burp client/server services
Date: Mon, 05 Nov 2018 12:45:56 +0000
Message-ID: <48762.rc230736452@nixpkgs.nixlore.dev>
In-Reply-To: <48762.rc230601524@nixpkgs.nixlore.dev>
References: <48762@nixpkgs.nixlore.dev> <48762.rc230601524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48762#discussion_r230736452
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/burp.nix b/nixos/modules/services/backup/burp.nix
> @@ -0,0 +1,653 @@
> [...]
> +          mkdir -m 0750 -p ${cfg.client.ca_csr_dir}
> +
> +          # This is need with current burp stable
> +          # In the future we should be able to reference ${burp_conf} directly
> +          # See also https://github.com/grke/burp/issues/620
> +          cp -f ${burp_conf} ${cfg.client.libDir}/burp.conf
> +
> +          # This may fail so keep trying until we get ${cfg.client.ssl_cert} from the server

Any suggestion on how to achieve that? I've seen this pattern used in other services but didn't notice a throttling mechanism.
