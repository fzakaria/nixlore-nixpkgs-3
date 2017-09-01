From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea module: init at 1.1.3
Date: Fri, 01 Sep 2017 15:19:56 +0000
Message-ID: <28851.rc136599685@nixpkgs.nixlore.dev>
In-Reply-To: <28851.patch.d11b7042f6c9@nixpkgs.nixlore.dev>
References: <28851@nixpkgs.nixlore.dev> <28851.patch.d11b7042f6c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28851#discussion_r136599685
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -0,0 +1,405 @@
> [...]
> +          default = "gitea";
> +          description = "Database user.";
> +        };
> +
> +        password = mkOption {
> +          type = types.str;
> +          default = "";
> +          description = "Database password.";

There should be an option to store this in a external file. Explanation: https://github.com/NixOS/nixpkgs/issues/24288
