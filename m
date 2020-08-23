From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 09:22:23 +0000
Message-ID: <49413.rc475195430@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473918718@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473918718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475195430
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

I see, I had assumed it was for security. In that case just updating the docs is good :+1:
