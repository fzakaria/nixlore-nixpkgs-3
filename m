From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] journalwatch: fix broken package, general maintenance
Date: Wed, 17 Apr 2019 20:59:31 +0000
Message-ID: <59424.rc276431473@nixpkgs.nixlore.dev>
In-Reply-To: <59424.rc275157758@nixpkgs.nixlore.dev>
References: <59424@nixpkgs.nixlore.dev> <59424.rc275157758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59424#discussion_r276431473
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/journalwatch.nix b/nixos/modules/services/logging/journalwatch.nix
> @@ -199,33 +221,34 @@ in {
> [...]
>        home = dataDir;
> -      # for journal access
> -      group = "systemd-journal";
> +      group = group;
>      };
>  
> +    systemd.tmpfiles.rules = [
> +      "d ${dataDir} 0750 ${user} ${group} - -"

Also much more elegant, thank you! :+1:
