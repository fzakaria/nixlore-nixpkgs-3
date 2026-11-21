From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.10.3
Date: Sat, 21 Nov 2026 08:03:47 +0000
Message-ID: <570970.rc4651490158@nixpkgs.nixlore.dev>
In-Reply-To: <570970.rc4504184490@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.rc4504184490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4651490158
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121080347.7V7f_Se2OhIdR-95rqZcx9wWF8Ow4O4SEZ9sd9siztw@z>

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -5,40 +5,85 @@
> [...]
> +  settingValueToString =
> +    value: if builtins.isBool value then lib.boolToString value else toString value;
> +
> +  # yq expression assigning each requested default (XML-aware: attributes are
> +  # addressed as `+@attr`, settings live in `.settings.section.category[].group.setting[]`).
> +  yqAssignment = lib.concatMapAttrsStringSep "\n    | " (
> +    id: value:
> +    "(.settings.section.category[].group.setting[] | select(.\"+@id\" == \"${id}\") | .default) = \"${settingValueToString value}\""

Done: switched to a Nix indented string; no more escaped double quotes.
