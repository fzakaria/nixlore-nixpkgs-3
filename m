From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Fri, 21 Aug 2020 17:59:57 +0000
Message-ID: <49413.rc474846739@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473918718@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473918718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r474846739
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -0,0 +1,297 @@
> [...]
> +
> +  username = config.users.users.epgstation.name;
> +  groupname = config.users.users.epgstation.group;
> +
> +  settingsFmt = pkgs.formats.json {};
> +  settingsTemplate = settingsFmt.generate "config.json" cfg.settings;
> +  preStartScript = let
> +    readPassword = f: if (f != null)

Please mention in the docs that a `null` password just disables password protection. Also maybe add a warning to the `openFirewall` option that the user may consider adding a password.
