From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-store-gcs-proxy service
Date: Thu, 20 Feb 2020 14:23:39 +0000
Message-ID: <79925.rc382029627@nixpkgs.nixlore.dev>
In-Reply-To: <79925.patch.96b472e95d66@nixpkgs.nixlore.dev>
References: <79925@nixpkgs.nixlore.dev> <79925.patch.96b472e95d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79925#discussion_r382029627
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nix-store-gcs-proxy.nix b/nixos/modules/services/networking/nix-store-gcs-proxy.nix
> @@ -0,0 +1,74 @@
> [...]
> +        NoNewPrivileges = true;
> +        LockPersonality = true;
> +        RestrictRealtime = true;
> +      };
> +    };
> +  });
> +
> +  meta.maintainers = maintainers.mrkkrp;

this should be a list of maintainers not just a single entry.
