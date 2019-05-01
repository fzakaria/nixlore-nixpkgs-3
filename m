From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Use upstream desktop entry
Date: Wed, 01 May 2019 12:54:36 +0000
Message-ID: <60499.rc280063517@nixpkgs.nixlore.dev>
In-Reply-To: <60499.rc279995612@nixpkgs.nixlore.dev>
References: <60499@nixpkgs.nixlore.dev> <60499.rc279995612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60499#discussion_r280063517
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

Hmm, it looks like the long name is hard-coded in the file: `strings $(nix-build -A chromium.browser)/libexec/chromium/chromium | grep chromium-browser`

I am not sure where does it come from. But [Arch package](https://www.archlinux.org/packages/extra/x86_64/chromium/) has the same thing, even though they do not use `StartupWMClass`.

Yeah, let’s keep things like they are for now.
