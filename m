From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Files: can't show audio/video informations
Date: Tue, 08 Jan 2019 22:26:10 +0000
Message-ID: <53631.c452474470@nixpkgs.nixlore.dev>
In-Reply-To: <53631@nixpkgs.nixlore.dev>
References: <53631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53631#issuecomment-452474470
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `Audio/Video` properties page comes from Totem, which uses GStreamer, so we would need to do either of these:

- patch the totem code by adding `lib.concatMapStrings (plugin: ''gst_registry_scan_path(gst_registry_get(), "${plugin}/lib/gstreamer-1.0");'' [ gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-ugly gst_all_1.gst-libav ]` after https://gitlab.gnome.org/GNOME/totem/blob/b4050524d6cd961b544ba834451a6c67e9142cc9/src/totem-properties-main.c#L111
- add the plugins to `nautilus`’s `buildInputs`
- rely on GStreamer plug-ins to be picked up from environment
