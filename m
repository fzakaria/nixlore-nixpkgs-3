From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer: Plugins are not found
Date: Fri, 18 Jan 2019 23:08:51 +0000
Message-ID: <10559.c455716861@nixpkgs.nixlore.dev>
In-Reply-To: <10559@nixpkgs.nixlore.dev>
References: <10559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10559#issuecomment-455716861
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was experimenting with `gst-inspect-1.0` on current master (197c393c2fd098ff46c722481c3b5576c38a4ba9). And it only dsiplays 1 plugin:

```
gst-inspect-1.0
staticelements:  bin: Generic bin
staticelements:  pipeline: Pipeline object

Total count: 1 plugin, 2 features
``` 

I installed all of the following in my `environment.systemPackages`:

```
gst_all_1.gstreamer
gst_all_1.gstreamer.dev 
gst_all_1.gst-plugins-base 
gst_all_1.gst-plugins-good 
gst_all_1.gst-plugins-bad 
gst_all_1.gst-plugins-ugly 
gst_all_1.gst-libav
```

What I would expect is for `gst-inspect-1.0` from `gst_all_1.gstreamer.dev ` to list all the plugins.

Also setting `GST_PLUGIN_SYSTEM_PATH_1_0=~/.nix-profile/lib/gstreamer-1.0` doesn't help as `~/.nix-profile/lib/gstreamer-1.0` doesn't even exist.

Is there something I'm missing?

EDIT: `GST_PLUGIN_SYSTEM_PATH_1_0=/run/current-system/sw/lib/gstreamer-1.0/` works. Now I'm wondering if there is a way to make this more seamless?

EDIT2: Apperently the `GST_PLUGIN_SYSTEM_PATH_1_0` is already properly set in [`gstreamer/core/default.nix`](https://github.com/nixos/nixpkgs/blob/master/pkgs/development/libraries/gstreamer/core/default.nix#L47) to:

```
wrapProgram "$prog" --suffix GST_PLUGIN_SYSTEM_PATH : "\$(unset _tmp; for profile in \$NIX_PROFILES; do _tmp="\$profile/lib/gstreamer-1.0''$\{_tmp:+:\}\$_tmp"; done; printf "\$_tmp")"
```

However for some reason it gets replaced in the final file the `"` get replaces by `'` which causes the expasion to fail.

```
export GST_PLUGIN_SYSTEM_PATH=$GST_PLUGIN_SYSTEM_PATH${GST_PLUGIN_SYSTEM_PATH:+':'}'$(unset _tmp; for profile in $NIX_PROFILES; do _tmp=$profile/lib/gstreamer-1.0${_tmp:+:}$_tmp; done; printf $_tmp)'
```

It is probably an issue with `wrapProgram`.

EDIT3: Issue might be caused by this: https://github.com/NixOS/nixpkgs/pull/31497
