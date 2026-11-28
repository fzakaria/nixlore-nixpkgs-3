From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/t3code: init
Date: Sat, 28 Nov 2026 10:08:31 +0000
Message-ID: <566470.rc4726521687@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.c2f4f8000b35@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.c2f4f8000b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4726521687
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128100831.9iEpuWl7WaMkoVv8FFH1Ddg4lp5ECQwd0O3MtXQWiJc@z>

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

LibreWolf, and Firefox set to delete cookies and site data on close, sign out of T3 Code at every restart.  When `programs.firefox` is enabled, the module could exempt the server's origin:

```suggestion
    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];

    # Keep the T3 Code sign-in when the browser clears site data on exit, as LibreWolf does by default.
    programs.firefox.policies.Cookies.Allow = lib.mkIf config.programs.firefox.enable [
      "http://localhost:${toString cfg.port}"
      "http://127.0.0.1:${toString cfg.port}"
    ];
```
