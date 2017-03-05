From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] phonon-gstreamer-backend: Hardcode GStreamer plugin paths
Date: Sun, 05 Mar 2017 20:18:39 +0000
Message-ID: <23504.rc104323167@nixpkgs.nixlore.dev>
In-Reply-To: <23504.rc104302045@nixpkgs.nixlore.dev>
References: <23504@nixpkgs.nixlore.dev> <23504.rc104302045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23504#discussion_r104323167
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

What I mean is, you could also write it like this to eliminate the substitution (particularly so since the patch is a small one):
```
patches = [
  (writeTextFile
    { name = "gst-plugins-paths.patch";
      text = ''
        Index: phonon-gstreamer-4.9.0/gstreamer/backend.cpp
        ===================================================================
        --- phonon-gstreamer-4.9.0.orig/gstreamer/backend.cpp
        +++ phonon-gstreamer-4.9.0/gstreamer/backend.cpp
        @@ -85,6 +85,8 @@ Backend::Backend(QObject *parent, const
                 "--gst-debug-no-color"
             };
         
        +    qputenv("GST_PLUGIN_PATH_1_0", "${gstPluginsPath}");
        +
             int argc = sizeof(args) / sizeof(*args);
             char **argv = const_cast<char**>(args);
             GError *err = 0;
        '';
    })
];
```
