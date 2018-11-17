From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromiumOzone: init new chromium derivative package for Wayland
Date: Sat, 17 Nov 2018 11:08:26 +0000
Message-ID: <50486.rc234404872@nixpkgs.nixlore.dev>
In-Reply-To: <50486.rc234391765@nixpkgs.nixlore.dev>
References: <50486@nixpkgs.nixlore.dev> <50486.rc234391765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50486#discussion_r234404872
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -18,10 +18,12 @@
> [...]
>  # optional dependencies
>  , libgcrypt ? null # gnomeSupport || cupsSupport
> +, libxkbcommon ? null, libdrm ? null, wayland ? null # useOzoneWayland
>  
>  # package customization
>  , enableNaCl ? false
>  , enableWideVine ? false
> +, useOzoneWayland ? false

That would be less confusing.
