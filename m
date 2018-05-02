From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] NixOS: Add networking.rini module
Date: Wed, 02 May 2018 07:42:06 +0000
Message-ID: <39691.rc185414582@nixpkgs.nixlore.dev>
In-Reply-To: <39691@nixpkgs.nixlore.dev>
References: <39691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39691#discussion_r185414582
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rina.nix b/nixos/modules/services/networking/rina.nix
> @@ -0,0 +1,185 @@
> [...]
> +
> +  cfg = config.networking.rina;
> +  configFile = pkgs.writeText "ipcmanager.conf" (builtins.toJSON {
> +    configFileVersion = "1.4.1";
> +    difConfigurations = map mkDifConfig cfg.difs;
> +    ipcProcessesToCreate = cfg.ipcs;
> +    localConfiguration = {
> +      consoleSocket = "/var/run/ipcm-console.sock";

```/var/run``` is deprecated. Should just be ```/run```.
