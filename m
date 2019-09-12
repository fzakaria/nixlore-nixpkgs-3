From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add useOzone and 'chromiumOzone' variant
Date: Thu, 12 Sep 2019 20:35:33 +0000
Message-ID: <61008.rc323937458@nixpkgs.nixlore.dev>
In-Reply-To: <61008.patch.ded3a323a7f4@nixpkgs.nixlore.dev>
References: <61008@nixpkgs.nixlore.dev> <61008.patch.ded3a323a7f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61008#discussion_r323937458
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -21,11 +21,13 @@
>  # optional dependencies
>  , libgcrypt ? null # gnomeSupport || cupsSupport
>  , libva ? null # useVaapi
> +, libxkbcommon, libdrm, wayland # useOzone

Do I need to `? null` all of these too?
