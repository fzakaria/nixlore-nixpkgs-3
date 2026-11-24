From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karere: 3.1.1 -> 4.7.1
Date: Tue, 24 Nov 2026 16:06:08 +0000
Message-ID: <592630.rc4682867637@nixpkgs.nixlore.dev>
In-Reply-To: <592630.patch.cadad4263b30@nixpkgs.nixlore.dev>
References: <592630@nixpkgs.nixlore.dev> <592630.patch.cadad4263b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592630#discussion_r4682867637
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124160608.XFAqC3oTF57gamimAu3k-5Jof8WweM0Xx0uDrWV3fvQ@z>

> diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
> @@ -50,34 +110,42 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    gst-plugins-good
> -    gst-plugins-bad
> -    gst-libav
> -  ]);
> -
> -  preFixup = ''
> -    gappsWrapperArgs+=(
> -      --set FLATPAK_ID io.github.tobagin.karere

We can't set `FLATPAK_ID` anymore, because the chromium sandbox would be disabled:
https://github.com/tobagin/karere/blob/aa9f6421bbfe9fc54468f8bcd5df103010a95030/src/cef_runtime.rs#L25-L27
