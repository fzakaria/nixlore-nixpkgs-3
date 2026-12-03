From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Thu, 03 Dec 2026 18:30:00 +0000
Message-ID: <566470.rc4789498404@nixpkgs.nixlore.dev>
In-Reply-To: <566470.rc4726521687@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.rc4726521687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4789498404
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203183000.Npxghha1azllP9aeaIE074UKcKf6-mWvwr3IQugdsqI@z>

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

> > from source, electron ships chromium for webview
> 
> I see. I just have never use the stand along GUI. We probably should vendor it rather than having it download at runtime.

see https://github.com/NixOS/nixpkgs/pull/555814
