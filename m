From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Sat, 21 Nov 2026 08:03:51 +0000
Message-ID: <570970.rc4651490479@nixpkgs.nixlore.dev>
In-Reply-To: <570970.rc4504255650@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.rc4504255650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4651490479
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121080351.pW61vJtiRd58gpkCRNAAcsVrAoxifC-J9Tng5bW8ARs@z>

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

Done: `ytdlp_source` and `deno_autodownload` now carry `<enable>false</enable>` (the child element Kodi already uses for display-only settings), so they cannot be changed from the UI. Build-time overrides remain possible through the `settings` argument.
