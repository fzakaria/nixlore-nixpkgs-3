From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Tue, 30 Jul 2019 17:33:13 +0000
Message-ID: <63863.rc308849156@nixpkgs.nixlore.dev>
In-Reply-To: <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r308849156
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,181 @@
> [...]
> +        ExecStart = "${cfg.package}/bin/yggdrasil -useconffile /etc/yggdrasil.conf";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        Restart = "always";
> +
> +        RuntimeDirectory = "yggdrasil";
> +        RuntimeDirectoryMode = "0700";
> +        BindReadOnlyPaths = mkIf configFileProvided
> +          [ "${cfg.configFile}:/run/yggdrasil/configFile.json" ];

```suggestion
          [ "${cfg.configFile}:/tmp/configFile.json" ];
```
Since I don't think you can do variable interpolation here, this seems like a more flexible path to use? Using private /tmp also lets one expose the RuntimeDirectory with more slightly liberal permissions (to say, share the admin socket to allow a group to use yggdrasilctl) without exposing the key config data (though for all I know that's a moot point if the socket interface allows you to read the key anyway?).
