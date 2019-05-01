From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Use upstream desktop entry
Date: Wed, 01 May 2019 02:32:21 +0000
Message-ID: <60499.rc279995612@nixpkgs.nixlore.dev>
In-Reply-To: <60499.patch.0f537a49e1cb@nixpkgs.nixlore.dev>
References: <60499@nixpkgs.nixlore.dev> <60499.patch.0f537a49e1cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60499#discussion_r279995612
X-GitHub-Login: jtojnar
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

Would renaming the desktop file to `chromium.desktop` allow us to get rid of the `StartupWMClass`. If I recall correctly, though I cannot find the reference other than [this](https://stackoverflow.com/a/11851378/160386) now, it should get the default value from the program name.

Though weirdly, `xprop WM_CLASS` says the window is indeed `chromium-browser`. Are we setting it somewhere like Gentoo does according to [this](https://superuser.com/questions/488391/chromium-always-starts-as-floating-in-awesome-wm#comment580617_488393)?
