From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mirakurun: init at 3.3.0
Date: Sun, 09 Aug 2020 10:02:48 +0000
Message-ID: <48740.rc467563251@nixpkgs.nixlore.dev>
In-Reply-To: <48740.rc467173124@nixpkgs.nixlore.dev>
References: <48740@nixpkgs.nixlore.dev> <48740.rc467173124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48740#discussion_r467563251
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
> @@ -0,0 +1,155 @@
> [...]
> +        };
> +
> +        environment = {
> +          SERVER_CONFIG_PATH = "/etc/mirakurun/server.yml";
> +          TUNERS_CONFIG_PATH = "/etc/mirakurun/tuners.yml";
> +          CHANNELS_CONFIG_PATH = "/etc/mirakurun/channels.yml";
> +          SERVICES_DB_PATH = "/var/db/mirakurun/services.json";
> +          PROGRAMS_DB_PATH = "/var/db/mirakurun/programs.json";

I've now added `restartTriggers` for all three configuration files.
