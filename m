From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Sickbeard/Sickgear/Sickrage: Init and module
Date: Thu, 13 Sep 2018 16:28:01 +0000
Message-ID: <46607.rc217450838@nixpkgs.nixlore.dev>
In-Reply-To: <46607.rc217419994@nixpkgs.nixlore.dev>
References: <46607@nixpkgs.nixlore.dev> <46607.rc217419994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46607#discussion_r217450838
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sickbeard.nix b/nixos/modules/services/networking/sickbeard.nix
> @@ -0,0 +1,79 @@
> [...]
> +          as an alternative to SickBeard
> +        '';
> +      };
> +      dataDir = mkOption {
> +        default = "/var/lib/sickbeard";
> +        description = "Path where to store data files.";
> +      };
> +      configFile = mkOption {

I think (according to [this](https://github.com/NixOS/nixpkgs/blob/80d7a4c87281b4fb41105e4bd22d4d600fdbf153/lib/types.nix#L236)) it means it's an absolute path? Which I think would be better here as, at least with sickgear, it seems like it puts relative paths relative to /. So it was failing when I tried it with types.str with a relative path. At least types.path enforces an absolute path
