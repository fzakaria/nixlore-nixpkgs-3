From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Tue, 01 Sep 2020 16:06:53 +0000
Message-ID: <49413.rc481260429@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc481237736@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc481237736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r481260429
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -0,0 +1,277 @@
> [...]
> +
> +let
> +  cfg = config.services.epgstation;
> +
> +  username = config.users.users.epgstation.name;
> +  groupname = config.users.users.epgstation.group;
> +
> +  settingsFmt = pkgs.formats.json {};

`settingsFmt` is used to generate JSON output from NixOS options. https://github.com/NixOS/nixpkgs/pull/75584
