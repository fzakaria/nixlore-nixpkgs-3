From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: Enable support for AV1 decoding via dav1d by default
Date: Sun, 25 Aug 2019 19:00:15 +0000
Message-ID: <66527.c524655206@nixpkgs.nixlore.dev>
In-Reply-To: <66527@nixpkgs.nixlore.dev>
References: <66527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66527#issuecomment-524655206
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The stable version of libaom is unusable grade outdated.

Agreed, I already checked what other distributions are doing but it seems like most distributions are also packaging the stable releases: https://repology.org/project/aom/versions
IIRC there where ~2.5k commits between `v1.0.0-errata1` and `master` (AFAIK also many performance improvements).

> Unfortunately libaom API seems to be quite unstable, and bumping it globally might break other users of libaom (that expect 1.0.0) than ffpmeg.

Most packages would hopefully only use it indirectly via ffmpeg which should be fine if ffmpeg still builds (AFAIK).

Currently, the only other package with a direct dependency on `libaom` is apparently `gst-plugins-bad`:
```
michael@jarvis> git grep libaom
pkgs/development/libraries/ffmpeg-full/default.nix:, libaom ? null # AV1 encoder
pkgs/development/libraries/ffmpeg-full/default.nix:  patches = [ ./prefer-libdav1d-over-libaom.patch ];
pkgs/development/libraries/ffmpeg-full/default.nix:    (enableFeature (libaom != null) "libaom")
pkgs/development/libraries/ffmpeg-full/default.nix:    libjack2 ladspaH lame libaom libass libbluray libbs2b libcaca libdc1394 libmodplug libmysofa
pkgs/development/libraries/ffmpeg-full/prefer-libdav1d-over-libaom.patch: extern AVCodec ff_libaom_av1_decoder;
pkgs/development/libraries/ffmpeg-full/prefer-libdav1d-over-libaom.patch: extern AVCodec ff_libaom_av1_encoder;
pkgs/development/libraries/gstreamer/bad/default.nix:, libaom
pkgs/development/libraries/gstreamer/bad/default.nix:    libaom
pkgs/development/libraries/libaom/default.nix:  name = "libaom-${version}";
pkgs/top-level/all-packages.nix:  libaom = callPackage ../development/libraries/libaom { };
```

> My proposal would be that we either build ffmpeg_4 with a known good git revision of libaom, or simply don't support libaom in ffmpeg_4 for the time being (so no encoding, unfortunately), and focus on libdav1d which is both more stable API-wise and faster at decoding.

I'll update this PR to focus on AV1 decoding via `dav1d` for now, but I have no objections if anyone else wants to look into adding `libaom` as well.

> The latter has the benefit of making dav1d the default decoder for AV1 in e.g. mpv (last time I checked it would default to the slower libaom unless you run mpv --vd=libdav1d)

Yeah, that's a bit annoying - would be great if `dav1d` would be the upstream default. I've added a small patch to `ffmpeg-full` to prefer `dav1d` (which we could use here as well).
