From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr v52: build on Hydra
Date: Thu, 07 Nov 2019 13:31:45 +0000
Message-ID: <72969.c551079891@nixpkgs.nixlore.dev>
In-Reply-To: <72969@nixpkgs.nixlore.dev>
References: <72969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72969#issuecomment-551079891
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Maybe I can go forward with adding `firefox-bin-52esr` attribute, then I will no longer need source-based Firefox. :thinking: But what is this `generated` attribute about?

Generated is probably version information provided by update generator

>> Have you tried to use old build with different LOCALE_ARCHIVE value (pointing to the _old_ version of the locale archive suitable for that old glibc)?
>
>no, but I don't think it fails because of locales. In some iteration of debugging I found that chain of calls was `firefox` -> `ffmpeg` -> `systemd-lib` -> `glibc`. I tried then to disable `pulseaudio`, but it caused `ffmpeg` rebuild, so I gave up. Also, even when I add `config.firefox.ffmpeg = false;` it still uses ffmpeg.

Hm. FFmpeg itself should be taken from the closure (and be old), it shouldn't be a problem per se? Another thing that comes from the environment is LD_LIBRARY_PATH with OpenGL drivers, maybe you also need to pin and override (in the _environment_) those?
