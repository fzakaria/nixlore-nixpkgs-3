From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 00:25:22 +0000
Message-ID: <65283.rc310411290@nixpkgs.nixlore.dev>
In-Reply-To: <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.patch.f0d23b63432d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310411290
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,121 @@
> [...]
> +    systemd.services.x2goserver = {
> +      description = "X2Go Server Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      unitConfig.Documentation = "man:x2goserver.conf(5)";
> +      serviceConfig = {
> +        Type = "forking";
> +        ExecStart = "${pkgs.x2goserver}/bin/x2gocleansessions";
> +        PIDFile = "/run/x2goserver.pid";

This service runs as root like this, you need to assign `User` and `Group`
