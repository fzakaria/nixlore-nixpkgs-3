From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Tue, 09 Jul 2019 18:53:22 +0000
Message-ID: <51947.rc301742409@nixpkgs.nixlore.dev>
In-Reply-To: <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r301742409
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -0,0 +1,76 @@
> [...]
> +    };
> +    users.groups.thelounge = {};
> +    systemd.services.thelounge = {
> +      description = "The Lounge web IRC client";
> +      wantedBy = [ "multi-user.target" ];
> +      environment = { THELOUNGE_HOME = dataDir; };
> +      preStart = "ln -sf ${pkgs.writeText "config.js" configJsData} ${dataDir}/config.js";
> +      script = "${pkgs.thelounge}/bin/thelounge start";

You can put this as `serviceConfig.ExecStart = "${pkgs.thelounge}/bin/thelounge start"`, which makes it have one less point of indirection.
