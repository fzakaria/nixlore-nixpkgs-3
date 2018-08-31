From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Fri, 31 Aug 2018 03:03:54 +0000
Message-ID: <45638.rc214234308@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc214229427@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc214229427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r214234308
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
> @@ -0,0 +1,102 @@
> [...]
> +    systemd.services.incron = {
> +      description = "File system events scheduler";
> +      wantedBy = [ "multi-user.target" ];
> +      path = cfg.extraPackages;
> +      preStart = "mkdir -m 710 -p /var/spool/incron";
> +      serviceConfig.Type = "forking";
> +      serviceConfig.PIDFile = "/run/incrond.pid";
> +      serviceConfig.ExecStart = "${pkgs.incron}/bin/incrond";

As discussed on IRC, changed from forking to simple.
