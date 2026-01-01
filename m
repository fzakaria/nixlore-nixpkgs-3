From: "SarcevicAntonio" <SarcevicAntonio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Files: can't show audio/video informations
Date: Thu, 01 Jan 2026 22:29:22 +0000
Message-ID: <53631.c3704189416@nixpkgs.nixlore.dev>
In-Reply-To: <53631@nixpkgs.nixlore.dev>
References: <53631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53631#issuecomment-3704189416
X-GitHub-Login: SarcevicAntonio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #195936 is a duplicate of this, I'm cross posting the workaround shared there for visibility (and to link this tracking issue + workaround in my nixos config lol)
```nix
# in configuration.nix
environment.sessionVariables.GST_PLUGIN_SYSTEM_PATH_1_0 = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
  pkgs.gst_all_1.gst-plugins-good
  pkgs.gst_all_1.gst-plugins-bad
  pkgs.gst_all_1.gst-plugins-ugly
  pkgs.gst_all_1.gst-libav
]
```
Note that you can have multiple incompatible GStreamer versions loaded at the same time if you mix stable and unstable channels or don't reboot after running `nixos-rebuild switch`.

Credit to @jtojnar, thanks for all the info here and there <3
