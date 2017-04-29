From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pulseaudio: enable if sound is enabled
Date: Sat, 29 Apr 2017 22:15:37 +0000
Message-ID: <25077.c298197882@nixpkgs.nixlore.dev>
In-Reply-To: <25077@nixpkgs.nixlore.dev>
References: <25077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25077#issuecomment-298197882
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Not broken yet. Can be reverted or apulse can be patched when and if
>they break it.
>
>They say it works for Skype: https://bbs.archlinux.org/viewtopic.php?id=187258
>Firefox still has ALSA.
>Everything else I know of uses ALSA.
>
>I see no blockers here.

Well, not yet.

>>>Also, it doesn't work too well with other pro-audio software, adds
>>>perceptible latency and stutter.
>>
>> Erm, does running something through PulseAudio add stutter to normal
>> software that bypasses PulseAudio? (I cannot exclude that, but my 
>> experience is not that bad).
>
>Yes, it happens. It depends on hardware, apparently. My main concern is
>latency, though.

Hm, maybe a global PA would break things for me too (in my case most 
software just doesn't try to use PA, but Firefox uses it; but PA is
user-local and even allegedely system DBus instance is not global — I am
OK with PA and DBus as long as their instances live in small isolated
worlds and don't take over everything). I wouldn't know because I don't
run literal NixOS on things where I play sound, though.

>And when we assemble enough of cool rejected stuff in one place people
>won't be able to ignore it, because they will want it. That's the master
>plan. AHAHAHAHA! ahem.

My plan is just to make it even simpler to reuse NixOS parts and,
ideally, to have multiple Nix-based systems installed side-by-side with
common bootloader management.

I am not completely excited by the module system, so I want just to
pluck random pieces from random branches, picking a couple of configs
from SLNOS will probably come some day, too.

>Heh, nice. Can I see those scripts anywhere? I feel like there could be
>something useful for SLNOS in them.

This is the main script to start following the references from:
https://github.com/7c6f434c/7c6f434c-configurations/blob/master/init-less-system/my/pseudo-system-thinkpad-rebuild.sh

The Common Lisp version is bootloader-management-compatible with that,
and in too much flux right now. The starting point is described in the
last lightining talk in:
http://european-lisp-symposium.org/static/2017/lt2.pdf
