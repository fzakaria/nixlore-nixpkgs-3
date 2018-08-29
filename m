From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Wed, 29 Aug 2018 00:46:21 +0000
Message-ID: <45638.rc213515512@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213500594@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213500594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213515512
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
> @@ -0,0 +1,89 @@
> [...]
> +    environment.etc."incron.deny" = mkIf (cfg.deny != null) {
> +      text = "${concatStringsSep "\n" cfg.deny}";
> +    };
> +
> +    systemd.services.incron = {
> +      description = "File system events scheduler";
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ config.system.path ];

Thanks for the suggestion. I've modified this so the user can explicitly set the path for the system incrontab.
