From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gerrit: init
Date: Mon, 09 Mar 2020 14:42:04 +0000
Message-ID: <82137.rc389734478@nixpkgs.nixlore.dev>
In-Reply-To: <82137.rc389615792@nixpkgs.nixlore.dev>
References: <82137@nixpkgs.nixlore.dev> <82137.rc389615792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82137#discussion_r389734478
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gerrit.nix b/nixos/modules/services/misc/gerrit.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +with lib;
> +
> +let
> +
> +  cfg = config.services.gerrit;
> +
> +  cmd = "${pkgs.jre_headless}/bin/java -jar ${cfg.package}/webapps/gerrit-${cfg.package.version}.war";

pushed to your PR as 17d73b82b0823efa641c8dd9fc04f2a0a4599fea

I also added a jvmOpts module option because it because quickly necessary to tune the JVM for larger gerrit instances.
