From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Files: can't show audio/video informations
Date: Mon, 06 Jul 2026 18:09:42 +0000
Message-ID: <53631.c4896119395@nixpkgs.nixlore.dev>
In-Reply-To: <53631@nixpkgs.nixlore.dev>
References: <53631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53631#issuecomment-4896119395
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since [#195936](https://github.com/NixOS/nixpkgs/issues/195936) is a duplicate of this, I'm cross posting the workaround shared there for visibility (and to link this tracking issue + workaround in my nixos config lol)
> 
> # in configuration.nix
> environment.sessionVariables.GST_PLUGIN_SYSTEM_PATH_1_0 = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [
>   pkgs.gst_all_1.gst-plugins-good
>   pkgs.gst_all_1.gst-plugins-bad
>   pkgs.gst_all_1.gst-plugins-ugly
>   pkgs.gst_all_1.gst-libav
> ]

Is it possible that this is breaking stuff in current unstable? Because my journal is flooded with lines like

> 'g_io_module_load': /nix/store/250qxwnb9ky20dgaxlmlp6s2il5xycbk-gst-plugins-good-1.26.11/lib/gstreamer-1.0/libgsttaglib.so: undefined symbol: g_io_module_load

Reverting this workaround seems to fix the issue.
