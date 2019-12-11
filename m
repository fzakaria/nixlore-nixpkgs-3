From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unit: enable sanboxing
Date: Wed, 11 Dec 2019 17:45:40 +0000
Message-ID: <75384.rc356741855@nixpkgs.nixlore.dev>
In-Reply-To: <75384.rc355663184@nixpkgs.nixlore.dev>
References: <75384@nixpkgs.nixlore.dev> <75384.rc355663184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75384#discussion_r356741855
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -99,17 +99,34 @@ in {
> [...]
> +        # Security
> +        NoNewPrivileges = true;
> +        # Sanboxing
> +        ProtectSystem = "full";
> +        ProtectHome = true;
>          RuntimeDirectory = "unit";
>          RuntimeDirectoryMode = "0750";
> +        RuntimeDirectoryPreserve = "yes";

Removed `RuntimeDirectoryPreserve`.
The unit process automatically creates a pid file, not systemd creates.
