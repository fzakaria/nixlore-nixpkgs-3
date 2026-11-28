From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Sat, 28 Nov 2026 13:41:12 +0000
Message-ID: <566470.rc4727236695@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4726521687@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4726521687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4727236695
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128134112.Sst_ImR291gFeqRnYMwi_62pcuIhV8aEa34aDwoRK-k@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,99 @@
> [...]
> +      }
> +      (lib.mkIf (cfg.user == "t3code") {
> +        isNormalUser = true;
> +        description = "T3 Code user";
> +      })
> +    ];
> +
> +    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];

shouldn't this be a blanket rule for localhost on firefox/librewolf module if anything? what happens with other selfhosted services?
