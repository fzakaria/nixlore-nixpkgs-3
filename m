From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] spotify: 1.0.96.181.gf6bc1b6b-12 -> 1.1.5.153.gf614956d-16
Date: Tue, 30 Jul 2019 09:21:51 +0000
Message-ID: <57800.c516339249@nixpkgs.nixlore.dev>
In-Reply-To: <57800@nixpkgs.nixlore.dev>
References: <57800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57800#issuecomment-516339249
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `apulse` in `LD_LIBRARY_PATH`, Spotify does not crash anymore when playing music, but the song stays at `0:00` and these errors appears:

```
1564478349.003 [apulse 10368] Z pa_stream_set_underflow_callback
1564478349.003 [apulse 10368] Z pa_stream_set_started_callback
[apulse] [error] do_connect_pcm: can't get initial hw parameters for playback device "default". Error code 1 (Operation not permitted)
[apulse] [error] do_connect_pcm: failed to open ALSA device. Apulse does no resampling or format conversion, leaving that task to ALSA plugins. Ensure that selected device is capable of playing a particular sample format at a particular rate. They have to be supported by either hardware directly, or by "plug" and "dmix" ALSA plugins which will perform required conversions on CPU.
```

I don't know a thing about ALSA/PulseAudio or sound servers in general, so I admit I have no idea what I'm doing :slightly_smiling_face:
