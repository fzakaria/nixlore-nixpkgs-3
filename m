From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Sat, 21 Nov 2026 08:03:42 +0000
Message-ID: <570970.rc4651489690@nixpkgs.nixlore.dev>
In-Reply-To: <570970.rc4220230070@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.rc4220230070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4651489690
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121080342.eMZtLn5dYXVwgpc2YZijmOYkAYOhLKcGOl_f-FGz7_g@z>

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

`passthru.pythonPath` is now only set when `settings.ytdlp_source == "system"`.
