From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Sat, 28 Nov 2020 19:14:44 +0000
Message-ID: <75866.rc532095890@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.725966b870d9@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.725966b870d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r532095890
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
> @@ -0,0 +1,26 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.spacenavd = {
> +      description = "spacenavd";
> +      after = [ "syslog.target" ];
> +      wantedBy = [ "graphical.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.spacenavd}/bin/spacenavd -d -l syslog";
> +        StandardError = "syslog";

Oh and actually one importing thing I missed before: This service currently runs as root, which is a security concern. Can you try making `DynamicUser = true` work? That would be ideal
