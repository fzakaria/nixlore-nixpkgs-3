From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Fri, 09 Oct 2020 21:42:01 +0000
Message-ID: <84324.rc502683301@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r502683301
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
> @@ -0,0 +1,162 @@
> [...]
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.baseDir}' - ${cfg.user} - - -"
> +    ];
> +
> +    users.users = optionalAttrs (cfg.user == "icecc") {
> +      icecc =  {
> +        description = "Icecc daemon user";
> +        home = cfg.baseDir;

Home directories are always created with 700 permissions, meaning the users group can't access it, which is usually not desired. So I suggest removing this line, and (assuming this is needed for the working directory), using `serviceConfig.WorkingDirectory` instead
