From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmplay2: 26.06.27 -> 26.12.21
Date: Wed, 23 Dec 2026 21:10:00 +0000
Message-ID: <548515.rc5038647582@nixpkgs.nixlore.dev>
In-Reply-To: <548515.patch.4a442086501b@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev> <548515.patch.4a442086501b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515#discussion_r5038647582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223211000.uQqIO2kH5p5ecBZ66_Ghmzc25Yu92hMn7znhpBD91wY@z>

> diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
> @@ -53,6 +55,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +                      'tr("\"yt-dlp\" is managed by your package manager, please update your system")' \
> +      --replace-fail 'if (QMPlay2Core.getSettings().getBool("YtDl/DontAutoUpdate"))' \
> +                      'if (true) // nix managed'
> +
> +    substituteInPlace src/gui/MainWidget.cpp \
> +      --replace-fail \
> +        'if (settings.getBool("AutoUpdates"))' \
> +        'if (false) // nix disabled, updates are managed by nixpkgs'

Should we not rather use a patch file for this instead?
