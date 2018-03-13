From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 17:19:20 +0000
Message-ID: <36881.c372746815@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372746815
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oops, sorry, I misread that part as being a question about `libpulseaudio`, not about the application. But the rest is still valid.

Just to be clear -- when application uses `libpulse` (or `libpulse-simple`) and tries to open a connection to it with some default settings, would those libraries try to launch PulseAudio? Not via DBus service launching as this requires a PulseAudio `.service` files installed so that's not applicable when `services.pulseaudio.enable` is disabled. I ask because if no this PR doesn't actually change any defaults and doesn't add security hardening much too -- with PulseAudio disabled applications won't use and almost code from it anyway. If yes on the other hand it does constitute a change of default behavior (okay by me but may be difficult if something relies on it).

> libglvnd

I agree that it was made for a different reason, what I meant is that our current usage of `LD_LIBRARY_PATH` is exactly for those cases -- to give applications machine-specific drivers (`libGL`, `sane` and others), and we'd like to move away from it when we can because there are multiple issues with it. BTW some applications also load dynamic libraries from hard-coded `/run/current-system/sw/lib` path (like Qt plugins). I wanted to consolidate all of this into one `/run/dynamic-libraries{,-32}`; PR was somewhere but it's unfinished (maybe I'll continue one day).

> , if you think FHS problem is too much of inconvenience, ok, I see your point.

FHS was just an example of problems with `LD_LIBRARY_PATH` so don't think over it much -- it's very similar to non-NixOS case so if it's solved probably FHS issue would be resolved automatically.

> libpulsevnd

May be the solution yes -- I'm not sure if that much work is worth it but technically that should solve what I pointed out. I hope there's something better though -- personally I feel it's too much complexity. Before implementing anything serious however we'd need to find out if it's a behavior change in the end and if it is, should we do it or not.
