From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: add support for gstreamer plugin
Date: Tue, 28 Apr 2020 19:55:54 +0000
Message-ID: <65835.rc416882820@nixpkgs.nixlore.dev>
In-Reply-To: <65835.patch.555b8c1a46c1@nixpkgs.nixlore.dev>
References: <65835@nixpkgs.nixlore.dev> <65835.patch.555b8c1a46c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65835#discussion_r416882820
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libextractor/default.nix b/pkgs/development/libraries/libextractor/default.nix
> @@ -28,7 +41,12 @@ stdenv.mkDerivation rec {
> [...]
>      })
> -  ];
> +  ] ++ stdenv.lib.optional gstreamerSupport (substituteAll {
> +    src = ./gst-hardcode-plugins.patch;
> +    load_gst_plugins = stdenv.lib.concatMapStrings
> +      (plugin: ''gst_registry_scan_path(gst_registry_get(), "${plugin}/lib/gstreamer-1.0");'')
> +      (gstPlugins gst_all_1);
> +  });

Just one missing comment:

```suggestion
  ] ++ stdenv.lib.optionals gstreamerSupport [
    # Libraries cannot be wrapped so we need to hardcode the plug-in paths.
    (substituteAll {
      src = ./gst-hardcode-plugins.patch;
      load_gst_plugins = stdenv.lib.concatMapStrings
        (plugin: ''gst_registry_scan_path(gst_registry_get(), "${plugin}/lib/gstreamer-1.0");'')
        (gstPlugins gst_all_1);
    })
  ];
```
