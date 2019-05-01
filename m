From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Use upstream desktop entry
Date: Wed, 01 May 2019 03:37:10 +0000
Message-ID: <60499.rc279999995@nixpkgs.nixlore.dev>
In-Reply-To: <60499.rc279995612@nixpkgs.nixlore.dev>
References: <60499@nixpkgs.nixlore.dev> <60499.rc279995612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60499#discussion_r279999995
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

No, if I did everything right, that doesn't help.
I can't quite figure out what we should do from those conversations:
https://bugs.chromium.org/p/chromium/issues/detail?id=174794
https://bugzilla.gnome.org/show_bug.cgi?id=673657

Seems like what we're doing is wrong. But it seems to be working for us (and Gentoo). I don't know how to fix it because chromium never seems to have `chromium` as it's `WM_CLASS`.

So I propose that we just keep things like they are because they seem to be working fine.
