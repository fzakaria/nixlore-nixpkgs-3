From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update: meguca, quicktemplate, statik, hydron -> Convert to buildGoModule
Date: Thu, 29 Aug 2019 15:32:19 +0000
Message-ID: <67666.rc319135890@nixpkgs.nixlore.dev>
In-Reply-To: <67666.rc318984972@nixpkgs.nixlore.dev>
References: <67666@nixpkgs.nixlore.dev> <67666.rc318984972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67666#discussion_r319135890
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -28,68 +28,122 @@ in with lib; {
> [...]
> +          }
> +        }
> +      '';
> +
> +      description = "Meguca server configuration in JSON format.";
> +    };
> +
> +    serverConfigFile = mkOption {

It's more so that we can link from the nix store into the `dataDir`.
Same used to be the case with `postgresArgsFile`.
