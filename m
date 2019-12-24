From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Tue, 24 Dec 2019 23:12:14 +0000
Message-ID: <76185.rc361231305@nixpkgs.nixlore.dev>
In-Reply-To: <76185.patch.0f642136c945@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.patch.0f642136c945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361231305
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/xow.nix b/nixos/modules/services/hardware/xow.nix
> @@ -0,0 +1,29 @@
> [...]
> +    environment.systemPackages = [ pkgs.xow ];
> +
> +    systemd.services.xow = {
> +      wantedBy = [ "multi-user.target" ];
> +      description = "Xbox One Wireless Dongle Driver";
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${pkgs.xow}/bin/xow

This runs the service with the `root` user which should be avoided. The simplest way is to use `serviceConfig.DynamicUser = true;`, though you might need some additional settings to make it work.
