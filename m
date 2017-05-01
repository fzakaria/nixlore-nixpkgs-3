From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] longview service: don't write passwords to nix store
Date: Mon, 01 May 2017 07:18:57 +0000
Message-ID: <24366.rc114105012@nixpkgs.nixlore.dev>
In-Reply-To: <24366.rc114099816@nixpkgs.nixlore.dev>
References: <24366@nixpkgs.nixlore.dev> <24366.rc114099816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24366#discussion_r114105012
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/longview.nix b/nixos/modules/services/monitoring/longview.nix
> @@ -35,10 +23,27 @@ in
> [...]
> +          Use <option>apiKeyFile</option> instead.
> +        '';
> +      };
> +
> +      apiKeyFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "/run/keys/longview-api-key";

We use /run/keys in all the examples of  https://github.com/NixOS/nixpkgs/issues/24288 because that's what nixops is using. See: https://nixos.org/nixops/manual/#idm140737318306400
