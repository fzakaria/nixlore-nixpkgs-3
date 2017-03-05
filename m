From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] phonon-gstreamer-backend: Hardcode GStreamer plugin paths
Date: Sun, 05 Mar 2017 02:02:13 +0000
Message-ID: <23504.rc104302045@nixpkgs.nixlore.dev>
In-Reply-To: <23504.patch.5a05f6f48316@nixpkgs.nixlore.dev>
References: <23504@nixpkgs.nixlore.dev> <23504.patch.5a05f6f48316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23504#discussion_r104302045
X-GitHub-Login: ixmatus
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

Since the patch file is so small and it relies on a generated value from Nix, why not inline it and template the `gstPluginPaths`? That way you don't need the `substituteInPlace` step.
