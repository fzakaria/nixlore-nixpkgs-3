From: "zibaone" <zibaone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kodiPackages.sendtokodi: 0.9.924 -> 0.11.3
Date: Sun, 11 Oct 2026 15:56:34 +0000
Message-ID: <570970.rc4242204560@nixpkgs.nixlore.dev>
In-Reply-To: <570970.rc4220171124@nixpkgs.nixlore.dev>
References: <570970@nixpkgs.nixlore.dev> <570970.rc4220171124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570970#discussion_r4242204560
X-GitHub-Login: zibaone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261011155634.TIvTVbeVBUF7V_J648xIuVm9qinmTqjfOl-c-PNWdnI@z>

> diff --git a/pkgs/applications/video/kodi/addons/sendtokodi/default.nix b/pkgs/applications/video/kodi/addons/sendtokodi/default.nix
> @@ -5,40 +5,69 @@
> [...]
> +    # add-ons do.
> +    mkdir -p lib
> +    ln -s ${ytdlp}/${kodi.pythonPackages.python.sitePackages}/yt_dlp lib/
> +
> +    # yt-dlp's JS-challenge solver scripts (used by its "deno" provider) are
> +    # shipped in the yt-dlp-ejs python package; expose them as well so that
> +    # no solver script is downloaded at runtime.
> +    ln -s ${kodi.pythonPackages.yt-dlp-ejs}/${kodi.pythonPackages.python.sitePackages}/yt_dlp_ejs lib/

I'm not really sure, see the comment below for details. from my window, we must, but I'd like to know your point of view.
