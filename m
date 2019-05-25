From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Use upstream desktop entry
Date: Sat, 25 May 2019 15:00:55 +0000
Message-ID: <60499.rc287565631@nixpkgs.nixlore.dev>
In-Reply-To: <60499.patch.0f537a49e1cb@nixpkgs.nixlore.dev>
References: <60499@nixpkgs.nixlore.dev> <60499.patch.0f537a49e1cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60499#discussion_r287565631
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -38,6 +38,25 @@ mkChromiumDerivation (base: rec {
> [...]
> +
> +    substituteInPlace $out/share/applications/chromium-browser.desktop \
> +      --replace "@@MENUNAME@@" "Chromium" \
> +      --replace "@@PACKAGE@@" "chromium" \
> +      --replace "Exec=/usr/bin/@@USR_BIN_SYMLINK_NAME@@" "Exec=chromium"
> +
> +    # Append more mime types to the end
> +    sed -i '/^MimeType=/ s/$/x-scheme-handler\/webcal;x-scheme-handler\/mailto;x-scheme-handler\/about;x-scheme-handler\/unknown/' \

You can avoid escaping `/` with `sed -i '/^MimeType=/ s,$,x-scheme-handler/webcal;x-scheme-handler/mailto;x-scheme-handler/about;x-scheme-handler/unknown,'`
