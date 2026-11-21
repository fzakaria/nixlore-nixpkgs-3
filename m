From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Sat, 21 Nov 2026 08:03:44 +0000
Message-ID: <570970.rc4651489859@nixpkgs.nixlore.dev>
In-Reply-To: <570970.rc4504175361@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.rc4504175361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4651489859
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121080344.MQD6QrVmzpMrkPM_aw26Qf5IJD8nomF5f0Xc-oX2w1U@z>

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -5,40 +5,85 @@
> [...]
> +    # yt-dlp's JS-challenge solver scripts (used by its "deno" provider) are
> +    # shipped in the yt-dlp-ejs python package; expose them as well so that
> +    # no solver script is downloaded at runtime.
> +    ln -s ${kodi.pythonPackages.yt-dlp-ejs}/${kodi.pythonPackages.python.sitePackages}/yt_dlp_ejs lib/
> +
> +    # Patch the default values of the given add-on settings.
> +    yq -p=xml -o=xml -i '
> +    ${yqAssignment}

Done: the yq command now receives `id` and `value` as exported shell variables and uses `strenv`, so neither the shell nor the yq expression has to quote them. The guard compares the value read back from `settings.xml`.
