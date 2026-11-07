From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.10.3
Date: Sat, 07 Nov 2026 23:55:36 +0000
Message-ID: <570970.rc4504225668@nixpkgs.nixlore.dev>
In-Reply-To: <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.patch.acffd9931148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4504225668
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107235536.LLODpoFwRWx-IDw5do6un7OJ-oJ9x4iIFV-lYVWAVUw@z>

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

IMO linking those should be conditional based on whether `settings.ytdlp_source` is set to `"system"` and `settings.deno_autodownload` is `false` resp.
