From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromiumOzone: init new chromium derivative package for Wayland
Date: Sat, 17 Nov 2018 10:49:51 +0000
Message-ID: <50486.rc234404364@nixpkgs.nixlore.dev>
In-Reply-To: <50486.rc234403871@nixpkgs.nixlore.dev>
References: <50486@nixpkgs.nixlore.dev> <50486.rc234403871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50486#discussion_r234404364
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -252,6 +255,13 @@ let
>        proprietary_codecs = true;
>        enable_hangout_services_extension = true;
>        ffmpeg_branding = "Chrome";
> +    } // optionalAttrs useOzoneWayland {

No, Ozone does not mean any sort of mutual exclusivity, and the GN flags here explicitly enable both the x11 and wayland backends for Ozone. The toggle here is really `useOzone`: ie, `useOzone=false` means the existing shipping Chromium display tech (GTK and X11), and `useOzone=true` means to switch to the new Chromium display stack (Ozone) and enable both the X11 and Wayland backends for it.
