From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromiumOzone: init new chromium derivative package for Wayland
Date: Sat, 17 Nov 2018 10:29:08 +0000
Message-ID: <50486.rc234403871@nixpkgs.nixlore.dev>
In-Reply-To: <50486.patch.60c832151234@nixpkgs.nixlore.dev>
References: <50486@nixpkgs.nixlore.dev> <50486.patch.60c832151234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50486#discussion_r234403871
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -252,6 +255,13 @@ let
>        proprietary_codecs = true;
>        enable_hangout_services_extension = true;
>        ffmpeg_branding = "Chrome";
> +    } // optionalAttrs useOzoneWayland {

Is chromium going to be mutual exclusive with x11 support?
