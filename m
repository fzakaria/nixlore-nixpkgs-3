From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rustdesk: init module
Date: Sun, 06 Dec 2026 18:20:07 +0000
Message-ID: <598289.rc4818118618@nixpkgs.nixlore.dev>
In-Reply-To: <598289.patch.0cd95b2922e1@nixpkgs.nixlore.dev>
References: <598289@nixpkgs.nixlore.dev> <598289.patch.0cd95b2922e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598289#discussion_r4818118618
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206182007.uKp2gebxfju7G9W30mSRHboKUw9QMjthQj0IFRP5TOY@z>

> diff --git a/nixos/modules/programs/rustdesk.nix b/nixos/modules/programs/rustdesk.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    hardware.uinput.enable = lib.mkIf cfg.uinput.enable true;
> +
> +    environment.sessionVariables = lib.mkIf cfg.gstreamer.enable {
> +      GST_PLUGIN_SYSTEM_PATH_1_0 = lib.mkDefault gstreamerPluginPath;
> +    };
> +
> +    systemd.services.rustdesk = {

Can you base the systemd config off upstream

https://github.com/rustdesk/rustdesk/blob/master/res/rustdesk.service
