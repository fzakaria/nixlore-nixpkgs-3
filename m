From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst-launch-1.0 prints printf usage on run
Date: Tue, 25 Jun 2019 00:00:18 +0000
Message-ID: <63751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63751
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On Ubuntu:

```
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/426028047db79f1ec567a0f60dcebc0b8ef1ddab.tar.gz nix-shell -p gst_all_1.gstreamer --run 'gst-launch-1.0 --version'
printf: usage: printf [-v var] format [arguments]
gst-launch-1.0 version 1.16.0
GStreamer 1.16.0
Unknown package origin
```

Why `printf: usage: printf [-v var] format [arguments]`?

It seems the wrapper is wrong somehow.

Contents:

```
#! /nix/store/w9ngash2dw3pvl98ysd79qy2rkkmc8my-bash-4.4-p23/bin/bash -e
export GST_PLUGIN_SYSTEM_PATH=$GST_PLUGIN_SYSTEM_PATH${GST_PLUGIN_SYSTEM_PATH:+:}$(unset _tmp; for profile in $NIX_PROFILES; do _tmp=$profile/lib/gstreamer-1.0${_tmp:+:}$_tmp; done; printf $_tmp)
exec -a "$0" "/nix/store/l94mb3cy5scyxvrhn04039l2yn183zbb-gstreamer-1.16.0-dev/bin/.gst-launch-1.0-wrapped"  "${extraFlagsArray[@]}" "$@"
```

Perhaps in `printf $_tmp`, `$_tmp` doesn't exist?

```
$ bash -x /nix/store/l94mb3cy5scyxvrhn04039l2yn183zbb-gstreamer-1.16.0-dev/bin/gst-launch-1.0 
++ unset _tmp
++ printf
printf: usage: printf [-v var] format [arguments]
+ export GST_PLUGIN_SYSTEM_PATH=
+ GST_PLUGIN_SYSTEM_PATH=
+ exec -a /nix/store/l94mb3cy5scyxvrhn04039l2yn183zbb-gstreamer-1.16.0-dev/bin/gst-launch-1.0 /nix/store/l94mb3cy5scyxvrhn04039l2yn183zbb-gstreamer-1.16.0-dev/bin/.gst-launch-1.0-wrapped
```

CC @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63751
