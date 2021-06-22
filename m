From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rhythmbox crashes and missing plugins
Date: Tue, 22 Jun 2021 21:28:36 +0000
Message-ID: <31155.c866346871@nixpkgs.nixlore.dev>
In-Reply-To: <31155@nixpkgs.nixlore.dev>
References: <31155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31155#issuecomment-866346871
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue.

To play WMA files in Rhythmbox I had to install `gst_all_1.gst-libav`, and set `GST_PLUGIN_PATH=/nix/var/nix/profiles/system/sw/lib/gstreamer-1.0`. (Actually I use `/run/current-system` instead.)

Should this environment variable be set when the package is installed? How do other distributions do this?

(Without that Rhythmbox outputs
```
Missing plugin: gstreamer|1.0|rhythmbox|Windows Media Audio 8 decoder|decoder-audio/x-wma, wmaversion=(int)2, bitrate=(int)128016
```

It didn't cause a crash for me though; that was probably a separate issue that was since fixed.)
