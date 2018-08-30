From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Thu, 30 Aug 2018 22:11:56 +0000
Message-ID: <44086.rc214196695@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.80c3ddbad814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r214196695
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -0,0 +1,165 @@
> [...]
> +      description = "Directory to store the Paperless data.";
> +    };
> +
> +    consumptionDir = mkOption {
> +      type = with types; nullOr str;
> +      default = "${cfg.dataDir}/consume";
> +      defaultText = "\${dataDir}/consume";
> +      description = "Directory from which new documents are imported.";

Please document what `null` means here.
