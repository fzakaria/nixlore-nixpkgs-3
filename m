From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: 0.11.0 -> 0.12.0
Date: Wed, 23 Dec 2026 10:09:39 +0000
Message-ID: <605400.c7988462793@nixpkgs.nixlore.dev>
In-Reply-To: <605400@nixpkgs.nixlore.dev>
References: <605400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605400#issuecomment-7988462793
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Broke on `linux` due to missing `/bin/sleep`: https://hydra.nixos.org/log/96vclkzrn997nwq2g4k5k43js3spsy3l-d2-0.12.0.drv:
> 
> ```
> v0.12.0
> --- FAIL: TestVideoEncoderFailuresPreserveDestination (0.01s)
>     --- FAIL: TestVideoEncoderFailuresPreserveDestination/render_failure (0.00s)
>         video_encoder_test.go:124: written false, error write |1: broken pipe
>             FFmpeg (libx264): exit status 127: /build/TestVideoEncoderFailuresPreserveDestinationrender_failure4264563653/001/ffmpeg: exec: line 2: /bin/sleep: not found
>     --- FAIL: TestVideoEncoderFailuresPreserveDestination/canceled (0.00s)
>         video_encoder_test.go:124: written false, error write |1: broken pipe
>             FFmpeg (libvpx-vp9): exit status 127: /build/TestVideoEncoderFailuresPreserveDestinationcanceled175186101/001/ffmpeg: exec: line 2: /bin/sleep: not found
> FAIL
> FAIL	github.com/d2lang/d2/internal/d2cli	16.893s
> FAIL
> ```
> 
> I wonder why `nixpkgs-review` worked.

Strange, I built it on linux locally, one Linux machine with raw NixOS and one NixOS on WSL. Both worked and compiled a binary that works. I wonder why these tests didn't fail on those machines. Clearly failing on hydra...
