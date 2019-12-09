From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unit: enable sanboxing
Date: Mon, 09 Dec 2019 20:19:08 +0000
Message-ID: <75384.rc355663184@nixpkgs.nixlore.dev>
In-Reply-To: <75384.patch.e1e0059667ec@nixpkgs.nixlore.dev>
References: <75384@nixpkgs.nixlore.dev> <75384.patch.e1e0059667ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75384#discussion_r355663184
X-GitHub-Login: flokli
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

Why do we set `RuntimeDirectoryPreserve=yes`? Looking at the `preStart` script, the only thing we do in `/run` is remove a file unit might have created during runtime…
