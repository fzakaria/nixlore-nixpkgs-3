From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mycroft: init at 0.9.19 [WIP]
Date: Sun, 04 Mar 2018 01:14:35 +0000
Message-ID: <36248.c370193573@nixpkgs.nixlore.dev>
In-Reply-To: <36248@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248#issuecomment-370193573
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   Can you, please, elaborate on PulseAudio issue?

Sure - it isn't actually so much of a pulseaudio issue as it's a "which run-mode do we use".

Mycroft needs to run as an unprivileged user and we can do this in 3 ways:

1. A normal script fired off by a user (this is what happens when you run the upstream-sanctioned start-mycroft.sh) which backgrounds a bunch of services. This is pretty ugly but allows mycroft to interact with the user's running pulseaudio instance.

2. A bunch of systemd user services which can also talk to the user's pulseaudio instance.

3. A bunch of systemd *system* services that require a system-wide pulseaudio instance.

So either mycroft should run in "appliance mode" if deployed to a Raspberry Pi or similar or in user-mode when used by a regular user. We then have to bring in pulseaudio in system mode if running as an appliance and probably fiddle that paths if running in user-mode.
