From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv + youtube-dl: Failed to initialize a decoder for codec 'av1'
Date: Sun, 14 Apr 2019 13:12:29 +0000
Message-ID: <54990.c482973126@nixpkgs.nixlore.dev>
In-Reply-To: <54990@nixpkgs.nixlore.dev>
References: <54990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54990#issuecomment-482973126
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For better repro you can use this command:
```
nix run -f https://github.com/NixOS/nixpkgs/archive/0fc80a5.tar.gz mpv -c mpv --no-config --ytdl-raw-options=format=397 "https://www.youtube.com/watch?v=MRqWaRMFsPs"
```

For me, `mpv` compiled with `ffmpeg-full` outputs: 
```
Error while decoding frame!
[ffmpeg/video] libaom-av1: Failed to decode frame: Bitstream not supported by this decoder
[ffmpeg/video] libaom-av1:   Additional information: Buffer -1 does not contain a decoded frame
```
