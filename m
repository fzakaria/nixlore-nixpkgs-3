From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errbot module: init
Date: Sun, 09 Oct 2016 21:19:20 +0000
Message-ID: <19372.rc82531869@nixpkgs.nixlore.dev>
In-Reply-To: <19372.patch.256d66b0c790@nixpkgs.nixlore.dev>
References: <19372@nixpkgs.nixlore.dev> <19372.patch.256d66b0c790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19372#discussion_r82531869
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/errbot.nix b/nixos/modules/services/misc/errbot.nix
> @@ -0,0 +1,103 @@
> [...]
> +      preStart = ''
> +        mkdir -p ${dataDir}
> +        chown -R errbot:errbot ${dataDir}
> +      '';
> +      serviceConfig = {
> +        Type = "simple";
> +        User = "errbot";
> +        Group = "errbot";

Nit: strictly redundant.
