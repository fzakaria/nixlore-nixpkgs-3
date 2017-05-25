From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: use graphical systemd user target
Date: Thu, 25 May 2017 20:12:31 +0000
Message-ID: <26094.rc118573905@nixpkgs.nixlore.dev>
In-Reply-To: <26094.rc118568140@nixpkgs.nixlore.dev>
References: <26094@nixpkgs.nixlore.dev> <26094.rc118568140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26094#discussion_r118573905
X-GitHub-Login: fpletz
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

`pinentry-gtk-2` works for me in X. :) I've removed the `PassEnvironment` because it's not needed anymore. (`GPG_TTY` is picked up by gpg).
