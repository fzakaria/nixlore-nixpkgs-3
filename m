From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentracker: init module
Date: Sun, 02 Oct 2016 23:17:02 +0000
Message-ID: <19176.rc81480488@nixpkgs.nixlore.dev>
In-Reply-To: <19176.patch.e9039c8b5acb@nixpkgs.nixlore.dev>
References: <19176@nixpkgs.nixlore.dev> <19176.patch.e9039c8b5acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19176#discussion_r81480488
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
> @@ -0,0 +1,73 @@
> [...]
> +      default = "";
> +    };
> +
> +    user = mkOption {
> +      type = types.str;
> +      description = ''
> +        User which will run opentracker. by default opentracker drops all
> +        privileges and runs in chroot after starting up as root.

This comment indicates to me that opentracker does chrooting/privsep by itself, but that won't work with `serviceConfig.User`. But if it doesn't do this itself, the isolation options used below are not comparable to an ordinary chroot, making the description somewhat misleading.
