From: "Mrmaxmeier" <Mrmaxmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Sun, 16 Dec 2018 22:11:57 +0000
Message-ID: <51947.rc241998466@nixpkgs.nixlore.dev>
In-Reply-To: <51947.rc241995602@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.rc241995602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r241998466
X-GitHub-Login: Mrmaxmeier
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

You're missing `--property=StateDirectory=thelounge`.
```console
$ sudo systemd-run --pty --property=DynamicUser=yes --property=StateDirectory=thelounge id
Running as unit: run-u751.service
Press ^] three times within 1s to disconnect TTY.
uid=64374 gid=64374 groups=64374
$ sudo systemd-run --pty --property=DynamicUser=yes --property=StateDirectory=thelounge id
Running as unit: run-u755.service
Press ^] three times within 1s to disconnect TTY.
uid=64374 gid=64374 groups=64374
```
