From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Tue, 04 Aug 2020 15:31:14 +0000
Message-ID: <48740.rc465138948@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc465124111@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc465124111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r465138948
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,155 @@
> [...]
> +              overflowTimeLimit = 30000;
> +            };
> +          '';
> +          description = "Extra options which are added to server.yml.";
> +        };
> +
> +        tunerSettings = mkOption {
> +          type = with types; nullOr (listOf attrs);

I've now changed it to use `settingsFmt` for file generation. Would it be acceptable to keep the types as is? It'd provide a somewhat stronger typing guarantee.
