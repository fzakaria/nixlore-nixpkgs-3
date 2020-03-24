From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add option to enable ozone (for Wayland)
Date: Tue, 24 Mar 2020 14:35:15 +0000
Message-ID: <82919.rc397200480@nixpkgs.nixlore.dev>
In-Reply-To: <82919.patch.b3e1a1bbbb5b@nixpkgs.nixlore.dev>
References: <82919@nixpkgs.nixlore.dev> <82919.patch.b3e1a1bbbb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82919#discussion_r397200480
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -264,6 +271,16 @@ let
>      } // optionalAttrs pulseSupport {
>        use_pulseaudio = true;
>        link_pulseaudio = true;
> +    } // optionalAttrs useOzone {
> +      use_ozone = true;
> +      ozone_platform_wayland = true;
> +      ozone_platform_x11 = true;
> +      ozone_auto_platforms = false;

I think we can drop `ozone_auto_platforms = false;` and as a result also `ozone_platform_wayland` and `ozone_platform_x11`.

This should then result in the Linux default:
```
      ozone_platform_headless = true
      ozone_platform = "x11"
      ozone_platform_wayland = true
      ozone_platform_x11 = true
      ozone_platform_gbm = true
```

[Source](https://source.chromium.org/chromium/chromium/src/+/master:ui/ozone/ozone.gni;l=67?q=ozone_platform_x11&ss=chromium%2Fchromium%2Fsrc&originalUrl=https:%2F%2Fcs.chromium.org%2F)
