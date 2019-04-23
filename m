From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden_rs: init at 1.8.0
Date: Tue, 23 Apr 2019 04:06:25 +0000
Message-ID: <55413.rc277511757@nixpkgs.nixlore.dev>
In-Reply-To: <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
References: <55413@nixpkgs.nixlore.dev> <55413.patch.ef1a43030bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55413#discussion_r277511757
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden_rs/default.nix b/nixos/modules/services/security/bitwarden_rs/default.nix
> @@ -0,0 +1,177 @@
> [...]
> +      group = "bitwarden_rs";
> +    };
> +
> +    users.extraGroups = optional (cfg.group == "bitwarden_rs") {
> +      name = "bitwarden_rs";
> +    };
> +
> +    environment.systemPackages = [ pkgs.bitwarden_rs ];

Since this is a server package, is there a point in including it here? Does the binary on its own serve any purpose?
