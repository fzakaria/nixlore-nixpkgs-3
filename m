From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freerdp fails to build
Date: Fri, 01 Aug 2014 07:34:34 +0000
Message-ID: <3424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3424
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using nix-channel https://nixos.org/channels/nixos-unstable. Running "nix-env -u '*'" fails when building freerdp. Here is tail of output:

```
[ 93%] Building C object channels/tsmf/client/ffmpeg/CMakeFiles/tsmf-client-ffmpeg-decoder.dir/tsmf_ffmpeg.c.o
100  434k  100  434k    0     0   204k      0  0:00:02  0:00:02 --:--:--  204k

fetching path `/nix/store/v1p598zjgii35jh4wa73kiv16scxnqax-libbonoboui-2.24.5'...
/tmp/nix-build-freerdp-1.1pre-ec6effc.drv-0/git-export/channels/tsmf/client/ffmpeg/tsmf_ffmpeg.c:48:15: error: field 'codec_id' has incomplete type
  enum CodecID codec_id;
               ^
/tmp/nix-build-freerdp-1.1pre-ec6effc.drv-0/git-export/channels/tsmf/client/ffmpeg/tsmf_ffmpeg.c: In function 'tsmf_ffmpeg_init_audio_stream':
/tmp/nix-build-freerdp-1.1pre-ec6effc.drv-0/git-export/channels/tsmf/client/ffmpeg/tsmf_ffmpeg.c:99:25: error: 'AVCodecContext' has no member named 'dsp_mask'
  mdecoder->codec_context->dsp_mask = AV_CPU_FLAG_SSE2 | AV_CPU_FLAG_MMX2;
                         ^
/tmp/nix-build-freerdp-1.1pre-ec6effc.drv-0/git-export/channels/tsmf/client/ffmpeg/tsmf_ffmpeg.c: In function 'tsmf_ffmpeg_decode_audio':
/tmp/nix-build-freerdp-1.1pre-ec6effc.drv-0/git-export/channels/tsmf/client/ffmpeg/tsmf_ffmpeg.c:351:32: error: 'AVCODEC_MAX_AUDIO_FRAME_SIZE' undeclared (first use in this function)
   mdecoder->decoded_size_max = AVCODEC_MAX_AUDIO_FRAME_SIZE + 16;
                                ^
/tmp/nix-build-freerdp-1.1pre-ec6effc.drv-0/git-export/channels/tsmf/client/ffmpeg/tsmf_ffmpeg.c:351:32: note: each undeclared identifier is reported only once for each function it appears in
make[2]: *** [channels/tsmf/client/ffmpeg/CMakeFiles/tsmf-client-ffmpeg-decoder.dir/tsmf_ffmpeg.c.o] Error 1
[qmake[1]: *** [channels/tsmf/client/ffmpeg/CMakeFiles/tsmf-client-ffmpeg-decoder.dir/all] Error 2
[qmake: *** [all] Error 2
[q[q[qbuilder for `/nix/store/f0mdcvpfv98s2v3zj19sfpqyn2a8is21-freerdp-1.1pre-ec6effc.drv' failed with exit code 2
killing process 19858
error: build of `/nix/store/f0mdcvpfv98s2v3zj19sfpqyn2a8is21-freerdp-1.1pre-ec6effc.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3424
