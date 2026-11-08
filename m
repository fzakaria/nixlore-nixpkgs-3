From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Sun, 08 Nov 2026 00:05:50 +0000
Message-ID: <570970.rc4504255650@nixpkgs.nixlore.dev>
In-Reply-To: <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4504255650
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261108000550.hcETUC2salCzZjIBnMy8DNo3WDOOYTYsuf4eCualwlk@z>

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -5,40 +5,85 @@
> [...]
> +  },
>  }:
>  
> +let
> +  settingValueToString =
> +    value: if builtins.isBool value then lib.boolToString value else toString value;
> +
> +  # yq expression assigning each requested default (XML-aware: attributes are

nixpkgs bundles `yt-dlp` & `deno` so IMO the add-on should not accidentally manage its own packaging.
So I suggest also setting the `enable="false"` attr on the `<setting>` tag, as described [in the Kodi Wiki](https://kodi.wiki/view/Add-on_settings#Conditions), to prevent Kodi users from changing this setting accidentally. Comparable to other packages here where native auto-updating is force disabled.

Nixpkgs users who want the plugin to manage its own stuff can then override the package with `settings = { };` if they really want this.
