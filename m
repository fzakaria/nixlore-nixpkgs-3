From: "bdarnell" <bdarnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: create service
Date: Sun, 15 Apr 2018 19:50:04 +0000
Message-ID: <38665.rc181594681@nixpkgs.nixlore.dev>
In-Reply-To: <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev> <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665#discussion_r181594681
X-GitHub-Login: bdarnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,162 @@
> [...]
> +
> +      host = mkOption {
> +        type = types.nullOr types.str;
> +        default = "localhost";
> +        description = "The hostname or IP address to listen on for intra-cluster and client communication.";
> +      };
> +
> +      insecure = mkOption {

We try to make insecure mode an explicit choice instead of a default wherever possible (unfortunately automating setup of secure clusters is still kind of an open problem).
