From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Mon, 15 Apr 2019 17:34:42 +0000
Message-ID: <51947.rc275468534@nixpkgs.nixlore.dev>
In-Reply-To: <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r275468534
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -0,0 +1,77 @@
> [...]
> +      description = "The Lounge web IRC client";
> +      wantedBy = [ "multi-user.target" ];
> +      environment = { THELOUNGE_HOME = dataDir; HOME = dataDir; };
> +      preStart = "ln -sf ${pkgs.writeText "config.js" configJsData} ${dataDir}/config.js";
> +      script = "${pkgs.thelounge}/bin/thelounge start";
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = builtins.baseNameOf dataDir;

`baseNameOf` is in the global scope, so you can drop the `builtins.`
