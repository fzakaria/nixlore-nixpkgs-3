From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] GNOME 3.16
Date: Thu, 23 Apr 2015 17:24:43 +0000
Message-ID: <7357.c95662173@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357#issuecomment-95662173
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see a problem with `webkitgtk24x`: it won't compile on staging, probably due to a glib update.

```
Source/WebCore/platform/graphics/gstreamer/VideoSinkGStreamer.cpp: In function 'gboolean webkitVideoSinkTimeoutCallback(gpointer)':
Source/WebCore/platform/graphics/gstreamer/VideoSinkGStreamer.cpp:121:5: error: reference to 'GMutexLocker' is ambiguous
     GMutexLocker lock(priv->bufferMutex);
     ^
In file included from /nix/store/a9k7gns05p61g090yy83vs9giysnn3jd-glib-2.44.0/include/glib-2.0/glib/gasyncqueue.h:32:0,
                 from /nix/store/a9k7gns05p61g090yy83vs9giysnn3jd-glib-2.44.0/include/glib-2.0/glib.h:32,
                 from /nix/store/a9k7gns05p61g090yy83vs9giysnn3jd-glib-2.44.0/include/glib-2.0/gobject/gbinding.h:28,
                 from /nix/store/a9k7gns05p61g090yy83vs9giysnn3jd-glib-2.44.0/include/glib-2.0/glib-object.h:23,
                 from Source/WebCore/platform/graphics/gstreamer/VideoSinkGStreamer.h:25,
                 from Source/WebCore/platform/graphics/gstreamer/VideoSinkGStreamer.cpp:29:
```
