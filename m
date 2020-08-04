From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Tue, 04 Aug 2020 16:57:22 +0000
Message-ID: <48740.rc465194880@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc465124111@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc465124111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r465194880
X-GitHub-Login: infinisil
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

I think we should still use the generic yaml type for this, because one motivation for such `settings` options is that the module is still usable even if upstream adds new program settings. If we restrict this to only a subset of yaml, people can't use it if upstream ever has a setting that isn't in that subset.
