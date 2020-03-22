From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Sun, 22 Mar 2020 00:06:24 +0000
Message-ID: <81626.c602123279@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-602123279
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, in Epiphany some pages are not rendered and I am getting

```
** (WebKitWebProcess:2): WARNING **: 00:56:07.481: WebKit wasn't able to find the GL video sink dependencies. Hardware-accelerated zero-copy video rendering can't be enabled without this plugin.
Cannot create EGL context: invalid display (last error: EGL_SUCCESS)
```

That points me to https://github.com/WebKit/webkit/blob/1e449c8097d5682a6fb3b5475b2260a7a376314e/Source/WebCore/platform/graphics/gstreamer/MediaPlayerPrivateGStreamer.cpp#L3521 and to https://github.com/WebKit/webkit/blob/1e449c8097d5682a6fb3b5475b2260a7a376314e/Source/WebCore/platform/graphics/gstreamer/GLVideoSinkGStreamer.cpp#L266

Will need to verify if these plug-ins are available:

https://gstreamer.freedesktop.org/documentation/opengl/index.html?gi-language=c
https://gstreamer.freedesktop.org/documentation/app/index.html?gi-language=c

**Edit:** We do seem to have those in `gst-plugins-base` and Epiphany does have them in runtime closure.

```ShellSession
$ env GST_DEBUG="*:3" epiphany https://files.freemusicarchive.org/storage-freemusicarchive-org/music/WFMU/Broke_For_Free/Directionless_EP/Broke_For_Free_-_01_-_Night_Owl.mp3
Cannot get default EGL display: EGL_BAD_PARAMETER
Cannot create EGL sharing context: invalid display (last error: EGL_SUCCESS)
0:00:00.518920234     2      0x1416f30 WARN       webkitglvideosink GLVideoSinkGStreamer.cpp:382:webKitGLVideoSinkProbePlatform: WebKit shared GL context is not available.

** (WebKitWebProcess:2): WARNING **: 02:52:35.329: WebKit wasn't able to find the GL video sink dependencies. Hardware-accelerated zero-copy video rendering can't be enabled without this plugin.
Cannot create EGL context: invalid display (last error: EGL_SUCCESS)
```
