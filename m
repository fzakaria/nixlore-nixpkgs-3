From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable pulseaudio by default
Date: Fri, 16 Feb 2018 21:22:46 +0000
Message-ID: <35005.c366362049@nixpkgs.nixlore.dev>
In-Reply-To: <35005@nixpkgs.nixlore.dev>
References: <35005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35005#issuecomment-366362049
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Looks like I currently use per-instance isolated PA instances for 
input. I.e. most instances do not have any sound access (as in: no PA 
and no permissions to open ALSA devices), some can play sound (PA), and
the launchers which open Firefox with URLs where I want microphone to
work start an isolated PA instance.

For playback Firefox ALSA code seems OK; I tried apulse and there are 
some missing interfaces to implement; if pressureaudio works translates
everything Firefox needs, it is a fine solution, but I am not sure if it
is a moving target.
