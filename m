From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Tue, 24 Dec 2019 22:57:48 +0000
Message-ID: <75866.rc361230645@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.725966b870d9@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.725966b870d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r361230645
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
> @@ -0,0 +1,27 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.spacenavd = {
> +      description = "spacenavd";
> +      after = [ "syslog.target" ];
> +      wantedBy = [ "graphical.target" ];
> +      serviceConfig = {
> +        Type = "forking";
> +        ExecStart = "${pkgs.spacenavd}/bin/spacenavd -l syslog";

In NixOS it is prefered for services to not put themselves in the background. You can pass `-d` in the options here and remove `Type = "forking"` for this.
