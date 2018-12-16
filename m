From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Sun, 16 Dec 2018 20:54:42 +0000
Message-ID: <51947.rc241995602@nixpkgs.nixlore.dev>
In-Reply-To: <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r241995602
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -0,0 +1,79 @@
> [...]
> +  cfg = config.services.thelounge;
> +  dataDir = "/var/lib/thelounge";
> +  configJsData = "module.exports = " + builtins.toJSON (
> +    { private = cfg.private; port = cfg.port; } // cfg.extraConfig
> +  );
> +
> +  thelounge-wrapper-script = pkgs.writeShellScriptBin "thelounge" ''
> +    systemd-run --pty --property=DynamicUser=yes \

Would a systemd user service not be better and why should it write to `/var/lib/thelounge` instead of the users home?
