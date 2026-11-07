From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Sat, 07 Nov 2026 23:41:02 +0000
Message-ID: <570970.rc4504184490@nixpkgs.nixlore.dev>
In-Reply-To: <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4504184490
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107234102.tquJcrWiJxyTQ9ZyNaoT3JiFY0Bf5y3NTUj40K3I2y0@z>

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

for readability, use doubled single quotes (`''`) for Nix string to avoid escaped double quotes (`\"`)
