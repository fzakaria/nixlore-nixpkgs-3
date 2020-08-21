From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Fri, 21 Aug 2020 20:37:07 +0000
Message-ID: <49413.rc474947915@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473918718@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473918718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r474947915
X-GitHub-Login: midchildan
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

I didn't add the the recommendation for password protection because it's only good for things like parental control, and not a meaningful security measure. I did, however,  add a warning recommending against exposing Epgstation to the open internet, as it's only meant for use inside a local network.
