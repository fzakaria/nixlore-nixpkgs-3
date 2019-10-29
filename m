From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openalSolf, mpv: fix, enable HRTF support
Date: Tue, 29 Oct 2019 16:34:50 +0000
Message-ID: <63628.c547514123@nixpkgs.nixlore.dev>
In-Reply-To: <63628@nixpkgs.nixlore.dev>
References: <63628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63628#issuecomment-547514123
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this out on the example 5.1 file you posted, with `mpv --ao=openal`.

Without the patch, it plays no audio, with the patch it manages conversion to stereo. It still doesn’t approach the pulseaudio downsampling though (channels to the front are the same loudness as channels to the back). I assume that’s what the HRTF files do.

Update: even when adding the `~/.alsoftrc` config, I hear no improvement.
