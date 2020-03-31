From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive doesn't find effects
Date: Tue, 31 Mar 2020 18:02:10 +0000
Message-ID: <83885.c606783828@nixpkgs.nixlore.dev>
In-Reply-To: <83885@nixpkgs.nixlore.dev>
References: <83885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83885#issuecomment-606783828
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One should probably delete (or move temporarily) `~/.config/kdenliverc` to get a fresh start. On fresh start, I get a dialog saying:

> Missing package: Frei0r effects (frei0r-plugins)
> provides many effects and transitions. Install recommended

On terminal, I can see:

```
Missing Frei0r module
Unable to find FFMpeg binary...
// FFMPEG ARGS:  ("-hide_banner", "-y", "-vaapi_device", "/dev/dri/renderD128", "-f", "lavfi", "-i", "smptebars=duration=5:size=1280x720:rate=25", "-vf", "format=nv12,hwupload", "-c:v", "h264_vaapi", "-an", "-f", "mp4", "/tmp/vhkVxw.mp4")
/// ++ VAAPI FAILED ::::::
// FFMPEG ARGS:  ("-hide_banner", "-y", "-hwaccel", "cuvid", "-f", "lavfi", "-i", "smptebars=duration=5:size=1280x720:rate=25", "-c:v", "h264_nvenc", "-an", "-f", "mp4", "/tmp/NqxXjv.mp4")
/// ++ NVENC FAILED ::::::
// FFMPEG ARGS:  ("-hide_banner", "-filters")
/// ++ SCALE_NPP NOT SUPPORTED
```
