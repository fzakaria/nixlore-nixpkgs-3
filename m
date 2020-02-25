From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Tue, 25 Feb 2020 01:07:42 +0000
Message-ID: <80561.rc383605808@nixpkgs.nixlore.dev>
In-Reply-To: <80561.patch.3c5c3971145b@nixpkgs.nixlore.dev>
References: <80561@nixpkgs.nixlore.dev> <80561.patch.3c5c3971145b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80561#discussion_r383605808
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
> @@ -0,0 +1,82 @@
> [...]
> +      before = [ "graphical.target" ];
> +      wants = [ "dbus.socket" "systemd-logind.service" "plymouth-deactivate.service" ];
> +      wantedBy = [ "graphical.target" ];
> +      conflicts = [ "getty@%i.service" "plymouth-quit.service" "plymouth-quit-wait.service" ];
> +
> +      restartIfChanged = false;
> +      serviceConfig = {
> +        ExecStart = "${pkgs.cage}/bin/cage -d -- ${cfg.program}";

`cage` supports rotation: https://github.com/Hjdskes/cage/pull/57

> This commit adds two command line switches. -r rotates the output 90
degrees clockwise and can be specified multiple times. -f flips the
output.

(We might need to bump the nixpkgs version for that, not sure - I checked with latest master)
