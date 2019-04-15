From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Mon, 15 Apr 2019 17:37:51 +0000
Message-ID: <51947.rc275469796@nixpkgs.nixlore.dev>
In-Reply-To: <51947.rc241995602@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.rc241995602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r275469796
X-GitHub-Login: infinisil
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

I don't think this is a good solution. `DynamicUser` works well when the service can run truly isolated, but in this case the user needs to interact with it, so it's not isolated anymore, and this is a workaround for that.

Instead you can just define a new user for thelounge (no static uid needed though) and use that instead of DynamicUser.
