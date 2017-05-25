From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: use graphical systemd user target
Date: Thu, 25 May 2017 19:47:33 +0000
Message-ID: <26094.rc118568857@nixpkgs.nixlore.dev>
In-Reply-To: <26094.rc118568140@nixpkgs.nixlore.dev>
References: <26094@nixpkgs.nixlore.dev> <26094.rc118568140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26094#discussion_r118568857
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -0,0 +1,61 @@
> [...]
> +    systemd.user.services.gpg-agent = {
> +      description = "GnuPG Agent";
> +      wantedBy = [ "default.target" "graphical.target" ];
> +      serviceConfig = {
> +        Type = "forking";
> +        ExecStart = "${pkgs.gnupg}/bin/gpg-agent --daemon "
> +          + optionalString cfg.agent.enableSSHSupport "--enable-ssh-support";
> +        PassEnvironment = "DISPLAY";

otherwise passing `--systemd` to dbus-update-activation-environment might be a good idea: https://dbus.freedesktop.org/doc/dbus-update-activation-environment.1.html or using systemctl --user import-environment
