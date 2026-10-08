From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.10.3
Date: Thu, 08 Oct 2026 14:25:36 +0000
Message-ID: <570970.rc4220179732@nixpkgs.nixlore.dev>
In-Reply-To: <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4220179732
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261008142536.X-77RroOQ4ymzHiWPc1Ri6O69p55d9PYN0B66XcMQhg@z>

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -5,40 +5,69 @@
> [...]
> +    # shipped in the yt-dlp-ejs python package; expose them as well so that
> +    # no solver script is downloaded at runtime.
> +    ln -s ${kodi.pythonPackages.yt-dlp-ejs}/${kodi.pythonPackages.python.sitePackages}/yt_dlp_ejs lib/
> +
> +    # Patch the default values of the given add-on settings.
> +    ${lib.concatMapAttrsStringSep "\n" (
> +      id: value:
> +      "sed -i '/<setting[^>]*id=\"${id}\"/,/<\\/setting>/ s#<default>[^<]*</default>#<default>${settingValueToString value}</default>#' resources/settings.xml"

Use a xml modification program like `yq-go` to avoid having to regex your way through structured formats.
