From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.10.3
Date: Sat, 21 Nov 2026 08:03:49 +0000
Message-ID: <570970.rc4651490300@nixpkgs.nixlore.dev>
In-Reply-To: <570970.rc4504225668@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.rc4504225668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4651490300
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121080349.r4IhX1Pnaw4turch7d0QTpG-zcWhKAKnn6kwU2lYNJ8@z>

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -5,40 +5,85 @@
> [...]
> +    # add-ons do.
> +    mkdir -p lib
> +    ln -s ${ytdlp}/${kodi.pythonPackages.python.sitePackages}/yt_dlp lib/
> +
> +    # yt-dlp's JS-challenge solver scripts (used by its "deno" provider) are
> +    # shipped in the yt-dlp-ejs python package; expose them as well so that
> +    # no solver script is downloaded at runtime.
> +    ln -s ${kodi.pythonPackages.yt-dlp-ejs}/${kodi.pythonPackages.python.sitePackages}/yt_dlp_ejs lib/

Both links and `passthru.pythonPath` are now gated on `settings.ytdlp_source == "system"`. I did not gate the `yt_dlp_ejs` link on `deno_autodownload`: `yt_dlp.extractor.youtube.jsc._builtin.ejs` imports `yt_dlp_ejs` whenever the system yt-dlp is used, independent of how Deno is provided, and without the package it falls back to `ScriptSource.WEB` (a runtime download). The add-on itself never manages ejs (`core/deno_manager.py` only downloads the Deno binary).
