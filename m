From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcelog: init Machine Check Exception Logging Daemon service
Date: Sun, 26 Feb 2017 16:02:00 +0000
Message-ID: <23214.rc103108377@nixpkgs.nixlore.dev>
In-Reply-To: <23214.rc103106767@nixpkgs.nixlore.dev>
References: <23214@nixpkgs.nixlore.dev> <23214.rc103106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23214#discussion_r103108377
X-GitHub-Login: grahamc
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

I added a few, but I tried several others that caused it to fail.
