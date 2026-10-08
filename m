From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.10.3
Date: Thu, 08 Oct 2026 14:29:33 +0000
Message-ID: <570970.rc4220230070@nixpkgs.nixlore.dev>
In-Reply-To: <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4220230070
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261008142933.UyCpInLE0Gis2mNNSE8f4sxoHJI5H43pVGloViki2Hs@z>

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -5,40 +5,69 @@
> [...]
> +    ${lib.concatMapAttrsStringSep "\n" (
> +      id: value:
> +      "sed -i '/<setting[^>]*id=\"${id}\"/,/<\\/setting>/ s#<default>[^<]*</default>#<default>${settingValueToString value}</default>#' resources/settings.xml"
> +    ) settings}
>    '';
> 
> +  passthru = {
> +    pythonPath = "lib";

This might not be needed anymore based on my earlier suggestions.
