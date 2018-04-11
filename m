From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: vmpk: 0.5.1 -> 0.6.2
Date: Wed, 11 Apr 2018 06:40:04 +0000
Message-ID: <33491.c380344141@nixpkgs.nixlore.dev>
In-Reply-To: <33491@nixpkgs.nixlore.dev>
References: <33491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33491#issuecomment-380344141
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt drumstick with libpulseaudio, exported DRUMSTICKRT, and ran vmpk.
I got:
```
Failed to create PulseAudio connection
Assertion 'p' failed at pulse/simple.c:273, function pa_simple_write(). Aborting.
[2]    8378 abort      vmpk
```

So I enabled pulseaudio, and now vmpk works.

As I'm sure you know, many people into linux-audio avoid PA like the plague.
Would it be possible to use vmpk without having PA running?

I also noted that jack is no longer supported. That makes vmpk less useful to me.
Any chance of getting it back?
