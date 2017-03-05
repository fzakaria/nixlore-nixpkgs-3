From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] phonon-gstreamer-backend: Hardcode GStreamer plugin paths
Date: Sun, 05 Mar 2017 12:52:15 +0000
Message-ID: <23504.rc104311912@nixpkgs.nixlore.dev>
In-Reply-To: <23504.rc104302045@nixpkgs.nixlore.dev>
References: <23504@nixpkgs.nixlore.dev> <23504.rc104302045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23504#discussion_r104311912
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/phonon/backends/gstreamer.nix b/pkgs/development/libraries/phonon/backends/gstreamer.nix
> @@ -29,6 +29,23 @@ stdenv.mkDerivation rec {
> [...]
> +      gst-plugins-base
> +      gst-plugins-good
> +      gst-plugins-ugly
> +      gst-plugins-bad
> +      gst-libav
> +    ]);
> +  postPatch = ''
> +    substituteInPlace gstreamer/backend.cpp --subst-var gstPluginPaths

I don't understand what that means...
