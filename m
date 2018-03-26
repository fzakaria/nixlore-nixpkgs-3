From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/docker-registry: add configuration options to support image deletions
Date: Mon, 26 Mar 2018 14:40:42 +0000
Message-ID: <37871.rc177114651@nixpkgs.nixlore.dev>
In-Reply-To: <37871.patch.afd3136e8efe@nixpkgs.nixlore.dev>
References: <37871@nixpkgs.nixlore.dev> <37871.patch.afd3136e8efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37871#discussion_r177114651
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
> @@ -27,6 +64,30 @@ in {
> [...]
> +      type = types.str;
> +      default = "localhost:6479";
> +      description = "Set redis host and port.";
> +    };
> +
> +    redisPassword = mkOption {
> +      type = types.str;
> +      default = "asecret";

we should not use set a secret as default here
