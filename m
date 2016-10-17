From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt gstreamer plugin does not work
Date: Mon, 17 Oct 2016 14:43:28 +0000
Message-ID: <19587.c254227830@nixpkgs.nixlore.dev>
In-Reply-To: <19587@nixpkgs.nixlore.dev>
References: <19587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19587#issuecomment-254227830
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the binaries need to be "wrapped" with GST_PLUGIN_PATH environment variable. Here is how I once wrapped a Qt application:

``` nix
    installPhase = ''
      make install

      # Wrap with GStreamer and Qt plugins
      wrapProgram "$out/bin/qt-app" \
          --prefix QT_PLUGIN_PATH : \
             ${stdenv.lib.makeSearchPath "/lib/qt5/plugins" [ qt5Full ]} \
          --prefix QML2_IMPORT_PATH : \
              ${stdenv.lib.makeSearchPath "lib/qt5/qml/" [ qt5Full ]} \
          --prefix GST_PLUGIN_PATH : \
          "${with gst_all_1; stdenv.lib.makeSearchPath "lib/gstreamer-1.0" [ gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly ]}" \
          --prefix NIX_PROFILES : "${qt5Full}"
    '';
```
