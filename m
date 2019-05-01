From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Use upstream desktop entry
Date: Wed, 01 May 2019 12:59:18 +0000
Message-ID: <60499.rc280064571@nixpkgs.nixlore.dev>
In-Reply-To: <60499.rc279995612@nixpkgs.nixlore.dev>
References: <60499@nixpkgs.nixlore.dev> <60499.rc279995612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60499#discussion_r280064571
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -38,6 +38,25 @@ mkChromiumDerivation (base: rec {
> [...]
> +    # Append more mime types to the end
> +    sed -i '/^MimeType=/ s/$/x-scheme-handler\/webcal;x-scheme-handler\/mailto;x-scheme-handler\/about;x-scheme-handler\/unknown/' \
> +      $out/share/applications/chromium-browser.desktop
> +
> +    # See https://github.com/NixOS/nixpkgs/issues/12433
> +    sed -i \
> +      -e '/\[Desktop Entry\]/a\' \
> +      -e 'StartupWMClass=chromium-browser' \

I think it might come from here: https://cs.chromium.org/chromium/src/chrome/installer/linux/common/chromium-browser/chromium-browser.info
