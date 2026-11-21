From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Sat, 21 Nov 2026 08:03:46 +0000
Message-ID: <570970.rc4651489995@nixpkgs.nixlore.dev>
In-Reply-To: <570970.rc4504181847@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.rc4504181847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4651489995
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121080346.CePA1GEMe41VvFC4Je7VjChLh4w_LlmaDA0XxWjZAnM@z>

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

Done: both expressions use Nix indented strings (`''`), and `id`/`value` are passed through `lib.escapeShellArg`.
