From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] r128gain: 0.9.3 -> 1.0.1
Date: Thu, 13 Feb 2020 17:30:30 +0000
Message-ID: <79924.r358412547@nixpkgs.nixlore.dev>
In-Reply-To: <79924@nixpkgs.nixlore.dev>
References: <79924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79924#pullrequestreview-358412547
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be a regression in the `beets` package

```
[47 built (2 failed), 176 copied (531.6 MiB), 153.6 MiB DL]
error: build of '/nix/store/nlqiwpvh7yc6xcpjljcvy2r9h38wj75z-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79924
2 package failed to build:
beets mopidy-gmusic

30 package built:
cozy dir2opus gtkpod libgpod whipper mpdris2 nicotine-plus pantheon.elementary-music picard puddletag python27Packages.ffmpeg-python python27Packages.gmusicapi python27Packages.mutagen python27Packages.podcats python37Packages.ffmpeg-python python37Packages.gmusicapi python37Packages.mutagen python37Packages.podcats python38Packages.ffmpeg-python python38Packages.gmusicapi python38Packages.mutagen python38Packages.podcats quodlibet quodlibet-full quodlibet-without-gst-plugins quodlibet-xine quodlibet-xine-full r128gain rofi-mpd split2flac
```
master:
```
[09:26:06] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A beets
/nix/store/dimbvay1js4amf0fhsf2n25g94ywwmlz-beets-1.4.9
```
