From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt gstreamer plugin does not work
Date: Mon, 24 Oct 2016 02:33:54 +0000
Message-ID: <19587.c255635509@nixpkgs.nixlore.dev>
In-Reply-To: <19587@nixpkgs.nixlore.dev>
References: <19587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19587#issuecomment-255635509
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added this to my nix-shell:

```
    shellHook = ''
      export QT_PLUGIN_PATH=${stdenv.lib.makeSearchPath "/lib/qt5/plugins" [ qt5.full ]}
      export QML2_IMPORT_PATH=${stdenv.lib.makeSearchPath "lib/qt5/qml" [ qt5.full ]}
      export GST_PLUGIN_PATH=${with gst_all_1; stdenv.lib.makeSearchPath "lib/gstreamer-1.0" [ gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly ]}
    '';
```

which added this to my environment:

```
[nix-shell:~/dev/unreel]$ echo $QT_PLUGIN_PATH
/nix/store/r6w6a92hy7q6b5nhxih6nvnnh1bl00ly-qt-5.6.1-1//lib/qt5/plugins

[nix-shell:~/dev/unreel]$ echo $GST_PLUGIN_PATH
/nix/store/9d6vpdgizvva73zkhqhqvyn60zvm0j14-gstreamer-1.8.2/lib/gstreamer-1.0:/nix/store/p5yfkjdz83a20n5xcnlzc1dx8v4lf5rq-gst-plugins-base-1.8.2/lib/gstreamer-1.0:/nix/store/3j032ycm91ir8127b0iyvary6ifh97xh-gst-plugins-good-1.8.2/lib/gstreamer-1.0:/nix/store/sfc22bysqmfwcpjlmaf25qami8z18hmy-gst-plugins-bad-1.8.2/lib/gstreamer-1.0:/nix/store/39d3815hl32zr6a592rl37p7mjyd1pbd-gst-plugins-ugly-1.8.2/lib/gstreamer-1.0
```

however I still get the error message:

```
defaultServiceProvider::requestService(): no service found for - "org.qt-project.qt.mediaplayer"
```
