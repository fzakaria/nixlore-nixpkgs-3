From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromiumOzone: init new chromium derivative package for Wayland
Date: Sat, 17 Nov 2018 02:03:25 +0000
Message-ID: <50486.rc234391765@nixpkgs.nixlore.dev>
In-Reply-To: <50486.patch.60c832151234@nixpkgs.nixlore.dev>
References: <50486@nixpkgs.nixlore.dev> <50486.patch.60c832151234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50486#discussion_r234391765
X-GitHub-Login: colemickens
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

possibly should just be "useOzone" since there is an x11 backend for Ozone and I currently have it enabled.
