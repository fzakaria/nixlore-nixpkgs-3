From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server module: init
Date: Fri, 04 May 2018 12:39:15 +0000
Message-ID: <39943.rc186068941@nixpkgs.nixlore.dev>
In-Reply-To: <39943.rc185998425@nixpkgs.nixlore.dev>
References: <39943@nixpkgs.nixlore.dev> <39943.rc185998425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39943#discussion_r186068941
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic-rest-server.nix b/nixos/modules/services/backup/restic-rest-server.nix
> @@ -0,0 +1,96 @@
> [...]
> +    systemd.services.restic-rest-server = {
> +      description = "Restic REST Server";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        PermissionsStartOnly = true;
> +        ExecStart = ''
> +          ${cfg.package}/bin/rest-server server \

I will check the command line, but I think you are right.
