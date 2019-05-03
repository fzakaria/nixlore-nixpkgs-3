From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg-full: nvenc doesn't imply nonfree licensing
Date: Fri, 03 May 2019 15:06:08 +0000
Message-ID: <55442.c489127728@nixpkgs.nixlore.dev>
In-Reply-To: <55442@nixpkgs.nixlore.dev>
References: <55442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55442#issuecomment-489127728
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to build ffmpeg with nvenv you have to bring in `nvidia-video-sdk` which is unfree.
Moreover [official instructions](https://developer.nvidia.com/ffmpeg) to enable nVidia hardware acceleration in ffmpeg recommends using `--enable-cuda --enable-cuvid --enable-nvenc --enable-nonfree` configure flags.

Even if the resulting built package is redistributable, it's still unfree.
