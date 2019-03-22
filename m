From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Fri, 22 Mar 2019 04:00:38 +0000
Message-ID: <57837.c475486439@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-475486439
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hyperfekt When I click on those h265 videos, they download. When I use `file:///` to navigate to them and play, I simply don't get any playback. However, since this is the same behavior I get from normal chromium builds from `nixos-unstable`, I don't see a problem with the change. When I tested the h264 videos, they also downloaded, but then played through the Mojo Decoder as well.

In fact, looking at the logs, it seems that it falls through the Mojo decoder, attempts the ffmpeg decoder and then reports an error (with or without my change):  
```
[1:15:0321/205908.993506:ERROR:render_media_log.cc(30)] MediaEvent: MEDIA_ERROR_LOG_ENTRY {"error":"FFmpegDemuxer: no supported streams"}
[1:1:0321/205908.993761:ERROR:render_media_log.cc(30)] MediaEvent: PIPELINE_ERROR DEMUXER_ERROR_NO_SUPPORTED_STREAMS
```

Screenshot of `chromium` from `nixos-unstable` trying to play the x265 video: 
![2019-03-21-210437_3840x2160_scrot](https://user-images.githubusercontent.com/327028/54800022-0b5e4200-4c1d-11e9-9fec-45414e8eda32.png)


This makes me more suspicious that the ffmpeg used by chromium is built without x265 support or something like that?

FINAL EDIT: I don't think we should expect Chromium to play HEVC content. We are (1) not using the system ffmpeg, and (2) we are not enable manual HEVC support. See here for more: https://github.com/google/shaka-packager/issues/501#issuecomment-436081656
