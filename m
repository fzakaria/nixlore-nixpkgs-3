From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Use upstream desktop entry
Date: Wed, 01 May 2019 02:44:30 +0000
Message-ID: <60499.rc279996508@nixpkgs.nixlore.dev>
In-Reply-To: <60499.rc279995612@nixpkgs.nixlore.dev>
References: <60499@nixpkgs.nixlore.dev> <60499.rc279995612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60499#discussion_r279996508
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

I think you might be right, Gentoo actually does the same thing as we:
https://gitweb.gentoo.org/repo/gentoo.git/tree/www-client/chromium/chromium-69.0.3497.92.ebuild?id=cccb1ca7f6e9d63f53a9ed3bbe1b34c3c9945a6d#n653
