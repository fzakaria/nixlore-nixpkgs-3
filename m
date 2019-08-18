From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a programs.podman module
Date: Sun, 18 Aug 2019 20:29:06 +0000
Message-ID: <54925.rc315001071@nixpkgs.nixlore.dev>
In-Reply-To: <54925.rc296442989@nixpkgs.nixlore.dev>
References: <54925@nixpkgs.nixlore.dev> <54925.rc296442989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54925#discussion_r315001071
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/podman.nix b/nixos/modules/programs/podman.nix
> @@ -0,0 +1,110 @@
> [...]
> +          "portMappings": true
> +        }
> +      }
> +    ]
> +}
> +    '';
> +
> +    environment.systemPackages = with pkgs; [ cfg.package cfg.conmonPackage cfg.runcPackage ];

CNI would be needed here too, or how does it work in conjunction with the configured CNI package?
