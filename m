From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add useOzone and 'chromiumOzone' variant
Date: Fri, 27 Sep 2019 13:18:06 +0000
Message-ID: <61008.rc329066895@nixpkgs.nixlore.dev>
In-Reply-To: <61008.rc323937458@nixpkgs.nixlore.dev>
References: <61008@nixpkgs.nixlore.dev> <61008.rc323937458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61008#discussion_r329066895
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -21,11 +21,13 @@
>  # optional dependencies
>  , libgcrypt ? null # gnomeSupport || cupsSupport
>  , libva ? null # useVaapi
> +, libxkbcommon, libdrm, wayland # useOzone

Since they are used in the chromiumOzone build they should be not null.
