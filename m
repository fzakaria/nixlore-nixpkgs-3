From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Enable swiftshader by default.
Date: Tue, 24 Mar 2020 19:10:27 +0000
Message-ID: <83304.rc397397573@nixpkgs.nixlore.dev>
In-Reply-To: <83304.patch.015bb28ae18f@nixpkgs.nixlore.dev>
References: <83304@nixpkgs.nixlore.dev> <83304.patch.015bb28ae18f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83304#discussion_r397397573
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -244,7 +244,7 @@ let
>        is_clang = stdenv.cc.isClang;
>        clang_use_chrome_plugins = false;
>        blink_symbol_level = 0;
> -      enable_swiftshader = false;
> +      enable_swiftshader = true;

Ideally I think it would be nice to remove this line to keep it as simple as possible (i.e. we only set values where we differ from the default), but that's optional. The upstream default can be seen [here](https://source.chromium.org/chromium/chromium/src/+/80.0.3987.149:ui/gl/BUILD.gn;l=15?originalUrl=https:%2F%2Fcs.chromium.org%2F).
