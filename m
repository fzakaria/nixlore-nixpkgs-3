From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Sun, 20 Dec 2026 14:32:08 +0000
Message-ID: <593588.rc4993427196@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.80aa1a5c514d@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.80aa1a5c514d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r4993427196
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,294 @@
> [...]
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Whether to open the firewall for the configured port.";
> +    };
> +
> +    dataDir = lib.mkOption {

I think we delete this, set CLEANUPARR_DATA_DIR to default of /var/lib/cleanuparr and set `StateDirectory = “cleanuparr”` to let systemd manage it and a user can create/manage their own if they want. We can then drop the temp files rule as well.
