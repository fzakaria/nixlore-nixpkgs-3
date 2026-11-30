From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Mon, 30 Nov 2026 07:20:44 +0000
Message-ID: <566470.rc4736034354@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4726521687@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4726521687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4736034354
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130072044.oaWtat-l8Man7ocR0muWkyniDGePQQe3CA8o8YMSQ_o@z>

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

> from source, electron ships chromium for webview

I see.  I just have never use the stand along GUI.  We probably should vendor it rather than having it download at runtime.
