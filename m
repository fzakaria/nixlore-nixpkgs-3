From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Sun, 08 Dec 2019 13:21:23 +0000
Message-ID: <75047.rc355185836@nixpkgs.nixlore.dev>
In-Reply-To: <75047.rc355184366@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.rc355184366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r355185836
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/trilium.nix b/nixos/modules/services/web-apps/trilium.nix
> @@ -0,0 +1,151 @@
> [...]
> +            PrivateTmp = "true";
> +          };
> +      };
> +
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d  ${cfg.dataDir}            0750 trilium trilium - -"

I find the spacing improves readability as it aligns the different fields.
I can live without it though if required.
