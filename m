From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Sun, 29 Nov 2026 00:00:32 +0000
Message-ID: <566470.rc4729327428@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4726521687@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4726521687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4729327428
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129000032.IQE4xKboSc7liuklZ1kDtGr0LWkcpGHxW_Eo2pJGDFo@z>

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

> shouldn't this be a blanket rule for localhost on firefox/librewolf module if anything?

It's a common pattern in Nixpkgs: <https://github.com/NixOS/nixpkgs/blob/2ced669bc364aaadc953d5891c0d3edb6f521a00/nixos/modules/programs/ente-auth.nix#L18>

> this is specific to firefox, which is not the default browser (chromium based is)

What do you mean by default?
