From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: networking.services: Add vpnc module
Date: Mon, 10 Feb 2020 14:06:43 +0000
Message-ID: <77892.rc377082060@nixpkgs.nixlore.dev>
In-Reply-To: <77892.rc368080168@nixpkgs.nixlore.dev>
References: <77892@nixpkgs.nixlore.dev> <77892.rc368080168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77892#discussion_r377082060
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpnc.nix b/nixos/modules/services/networking/vpnc.nix
> @@ -0,0 +1,97 @@
> [...]
> +        default = "linux";
> +        type = types.separatedString "";
> +        description = "Your group name";
> +      };
> +      secret = mkOption {
> +        default = "";
> +        type = types.separatedString "";
> +        description = "Your shared secret";

I second that. Never store secrets in the Nix store (unless hashed). Better point to a file.
