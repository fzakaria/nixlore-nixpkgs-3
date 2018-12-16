From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Sun, 16 Dec 2018 22:02:38 +0000
Message-ID: <51947.rc241998101@nixpkgs.nixlore.dev>
In-Reply-To: <51947.rc241995602@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.rc241995602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r241998101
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

This will not work. There is a new uid on every run.

```console
$ sudo systemd-run --pty --property=DynamicUser=yes id
Running as unit: run-u1538.service
Press ^] three times within 1s to disconnect TTY.
uid=62575 gid=62575 groups=62575
$ sudo systemd-run --pty --property=DynamicUser=yes id
Running as unit: run-u1537.service
Press ^] three times within 1s to disconnect TTY.
uid=61729 gid=61729 groups=61729
```

I would suggest to create a user using `users.users` without allocating a static uid. When the module is configured for the first time, this will assign a uid and a passwd entry so that sudo can be used.
