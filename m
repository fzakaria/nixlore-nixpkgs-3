From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Packages depending on `mpv` that should depend on `mpv-unwrapped` instead
Date: Wed, 02 Dec 2026 08:23:02 +0000
Message-ID: <596480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596480
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202082302.5rb56DKIp8sXAnbJQuH_Ovumvn6kK7ScwQbaba7Hijk@z>

There are many packages that depend on `mpv` but should depend on `mpv-unwrapped` instead. Using `mpv-unwrapped` has the benefit of smaller closure size and less rebuilds, mainly because it does not depend on `yt-dlp`. The expected reduction in closure size is about 240 MiB for each affected package that does not already depend on `yt-dlp`.

Here is a list of packages that I believe should make the change:

- [ ] `ani-cli`
- [ ] `bluebubbles` #596758
- [x] `celluloid` #463164
- [ ] `castero`
- [ ] `cine` #604821
- [ ] `cplay-ng` #609725
- [ ] `curseradio`
- [ ] `delfin` #596752
- [ ] `dmlive`
- [x] `feishin` #495910
- [ ] `ff2mpv`
- [ ] `gophertube`
- [ ] `gonic`
- [ ] `hydrus`
- [ ] `hypnotix`
- [ ] `invidtui`
- [ ] `jellytui`
- [x] `jellyfin-mpv-shim` #596761
- [ ] `jellyfin-tui`
- [ ] `jftui`
- [ ] `kdePackages.kalarm`
- [ ] `kikoplay`
- [ ] `klipperscreen`
- [ ] `linux-wallpaperengine`
- [ ] `losange`
- [x] `memento` #597292
- [ ] `minitube`
- [ ] `mov-cli`
- [ ] `mpc-qt`
- [ ] `mpvpaper`
- [ ] `photoqt`
- [ ] `pipe-viewer`
- [ ] `previewqt`
- [ ] `python3Packages.mpv`
- [ ] `python3Packages.python-mpv-jsonipc`
- [ ] `qimgv`
- [ ] `qtgreet`
- [ ] `radio-cli`
- [ ] `radioboat`
- [ ] `simple-live-app`
- [ ] `stremio-linux-shell`
- [ ] `somafm-cli`
- [ ] `switchfin`
- [ ] `tplay`
- [ ] `vidcutter`
- [ ] `wtwitch`
- [ ] `ytfzf`
- [ ] `ytui-music`

Packages that already depend on `yt-dlp` in addition to `mpv` (they benefit very little in terms of closure sizes) are:

- `ani-cli`
- `gophertube`
- `hypnotix`
- `invidtui`
- `memento`
- `pipe-viewer`
- `ytfzf`
- `ytui-music`

Packages that depend on `mpv` but does not have it in the closure (they do no benefit at all in terms of closure sizes) are:

- `ff2mpv`: `mpv` is only a build input
- `jftui`: only `libmpv` enters the closure
- `python3Packages.python-mpv-jsonipc`: `mpv` is only a test input

Packages that depend on `mpv` but should not depend on `mpv-unwrapped`:

- `ff2mpv-go`: relies on the wrapper
- `svp`: overrides the wrapper
- `youtube-tui`: relies on the wrapper

The change is easy to make: simply replacing `mpv` with `mpv-unwrapped` should work. For each package in the list, this is simply a 2-line diff.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596480
