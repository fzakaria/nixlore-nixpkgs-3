From: "xantoz" <xantoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: Enable support for AV1 decoding via dav1d by default
Date: Sat, 24 Aug 2019 16:12:06 +0000
Message-ID: <66527.c524562499@nixpkgs.nixlore.dev>
In-Reply-To: <66527@nixpkgs.nixlore.dev>
References: <66527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66527#issuecomment-524562499
X-GitHub-Login: xantoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stable version of libaom is unusable grade outdated. On my personal system I build it from a git snapshot (rev 32185d165e0a238a32b20c5bbd59e360bd46d067 currently. Could probably go a bit newer). At least for my mpv closure.

See: https://github.com/xantoz/nixconfig/blob/80d35cbac842e1a47ffdf72b1cca648655a6629c/overlays/local/pkgs/default.nix#L65 

Unfortunately libaom API seems to be quite unstable, and bumping it globally might break other users of libaom (that expect 1.0.0) than ffpmeg.

My proposal would be that we either build ffmpeg_4 with a known good git revision of libaom, or simply don't support libaom in ffmpeg_4 for the time being (so no encoding, unfortunately), and focus on libdav1d which is both more stable API-wise and faster at decoding. The latter has the benefit of making dav1d the default decoder for AV1 in e.g. mpv (last time I checked it would default to the slower libaom unless you run ```mpv --vd=libdav1d```)

*Edit: Misc clarifications. Change the link into my nixconfig, as it was pointing to a revision of it with not quite working libaom*
