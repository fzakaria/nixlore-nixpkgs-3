From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Tue, 02 Feb 2021 22:07:15 +0000
Message-ID: <75866.rc568964293@nixpkgs.nixlore.dev>
In-Reply-To: <75866.rc532095890@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.rc532095890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r568964293
X-GitHub-Login: flokli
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

This should be a a per-user service, which will make discovering the running X11 server etc. much easier (and the reason for why we patch it to use XDG_RUNTIME_DIR.
