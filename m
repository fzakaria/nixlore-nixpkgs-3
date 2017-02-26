From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: init Machine Check Exception Logging Daemon service
Date: Sun, 26 Feb 2017 15:00:14 +0000
Message-ID: <23214.rc103106767@nixpkgs.nixlore.dev>
In-Reply-To: <23214.patch.14305066667a@nixpkgs.nixlore.dev>
References: <23214@nixpkgs.nixlore.dev> <23214.patch.14305066667a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23214#discussion_r103106767
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/mcelog.nix b/nixos/modules/hardware/mcelog.nix
> @@ -0,0 +1,32 @@
> [...]
> +  config = mkIf config.hardware.mcelog.enable {
> +    systemd.services.mcelog = {
> +      description = "Machine Check Exception Logging Daemon";
> +      wantedBy = "multi-user.target";
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.mcelog}/bin/mcelog --daemon --foreground";
> +        SuccessExitStatus = [ 0 15 ];

We definitely need a better framework to easily lock down services, but in the mean time do you mind throwing in as many of the ones listed [here](https://github.com/NixOS/nixpkgs/issues/20186#issuecomment-272089856) as possible?
