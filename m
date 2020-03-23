From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Mon, 23 Mar 2020 00:09:23 +0000
Message-ID: <81079.c602302982@nixpkgs.nixlore.dev>
In-Reply-To: <81079@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#issuecomment-602302982
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [source code](https://github.com/gufoe/text-translator/blob/2992bb34574c366f602056f0d3eadb48ebc988b3/google_tts.js#L11), it might be caused by missing `playbin` element. According to the [GStreamer docs](https://gstreamer.freedesktop.org/documentation/playback/playbin.html?gi-language=c#factory-details), that comes from `gst_all_1.gst-plugins-base` package. Playing with gjs looks like that could be the case:
```ShellSession
$ nix-shell -p gobject-introspection -p gst_all_1.gstreamer -p gst_all_1.gst-plugins-base -p gjs --run "gjs -c \"print(imports.gi.Gst.init(null)); print(imports.gi.Gst.ElementFactory.make('playbin', 'player'))\""

[object instance wrapper GType:GstPlayBin jsobj@0x155c07588970 native@0x21f6510]
$ nix-shell -p gobject-introspection -p gst_all_1.gstreamer -p gjs --run "gjs -c \"print(imports.gi.Gst.init(null)); print(imports.gi.Gst.ElementFactory.make('playbin', 'player'))\""

null
```
Could you try another registry hack: https://github.com/NixOS/nixpkgs/pull/57619/files This should be the JavaScript equivalent:
```ShellSession
$ basePlugins=$(nix-build '<nixpkgs>' -A gst_all_1.gst-plugins-base --no-out-link)
$ nix-shell -p gobject-introspection -p gst_all_1.gstreamer -p gjs --run "gjs -c \"print(imports.gi.Gst.init(null)); imports.gi.Gst.Registry.get().scan_path('$basePlugins/lib/gstreamer-1.0'); print(imports.gi.Gst.ElementFactory.make('playbin', 'player'))\""

[object instance wrapper GType:GstPlayBin jsobj@0x99cf9488a00 native@0xc31c70]
```
