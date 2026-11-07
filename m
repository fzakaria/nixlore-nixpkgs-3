From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.10.3
Date: Sat, 07 Nov 2026 23:39:58 +0000
Message-ID: <570970.rc4504181847@nixpkgs.nixlore.dev>
In-Reply-To: <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4504181847
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107233958.xmk3p7iYUzyC16Ho1F_hR2rXQuOrBxqpbQz5sX1Cp9U@z>

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -5,40 +5,85 @@
> [...]
> +    "(.settings.section.category[].group.setting[] | select(.\"+@id\" == \"${id}\") | .default) = \"${settingValueToString value}\""
> +  ) settings;
> +
> +  # Read the values back and fail the build if one did not land (upstream may
> +  # restructure settings.xml).
> +  yqGuard = lib.concatMapAttrsStringSep "\n" (
> +    id: value:
> +    "[ \"$(yq -p=xml -o=json -r '.settings.section.category[].group.setting[] | select(.\"+@id\" == \"${id}\") | .default' resources/settings.xml)\" = \"${settingValueToString value}\" ] || { echo 'resources/settings.xml: default for ${id} was not applied' >&2; exit 1; }"

- for readability, use doubled single quotes (`''`) for Nix string to avoid escaped double quotes (`\"`)
- use `lib.escapeShellArg` for the value
