From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gstreamer 1.4 -> 1.6 and pitivi 0.94 -> 0.95
Date: Sun, 06 Dec 2015 10:12:14 +0000
Message-ID: <11491.c162296599@nixpkgs.nixlore.dev>
In-Reply-To: <11491@nixpkgs.nixlore.dev>
References: <11491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11491#issuecomment-162296599
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After testing cheese with/without this PR, it seems to regress somewhat. It seems to struggle with keeping up with the data rate:

```
(cheese:5562): cheese-WARNING **: Can't record audio fast enough: gstaudiobasesrc.c(866): gst_audio_base_src_create (): /GstCameraBin:camerabin/GstAutoAudioSrc:audiosrc/GstPulseSrc:audiosrc-actual-src-puls:
Dropped 10584 samples. This is most likely because downstream can't keep up and is consuming samples too slowly.
```

On master branch (eeb2935ac5a74eeb3d2e32f311fd6e6ef743e78c) I can capture 1280x720 without any warnings / dropped samples. But with this PR, I have to reduce the resolution to 320x240 (or else the recording will have lots of dropped video/audio samples => really poor video).
