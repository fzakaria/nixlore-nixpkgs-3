From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Sat, 11 Nov 2017 14:26:55 +0000
Message-ID: <29392.c343668908@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-343668908
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Night Light isn't working for some reason. Unfortunately I'm not getting any error in journald when turning it on, so not sure what the problem is.

Maybe something to do with the color manager errors that appear on startup? I opened https://github.com/hughsie/colord/issues/61

> wacom settings doesn't work properly, the overlay pops up, but there's no buttons. I'm getting this stacktrace in the journal log when activating the overlay by clicking 

Not sure, I only see the following with my old tablet:

![bamboo one settings](https://user-images.githubusercontent.com/705123/32689324-a287bfec-c6e2-11e7-94b5-75a84828d6ec.png)

As for the crash, it should probably be reported upstream.

> While testing, I rediscovered #25968; the module should probably add caribou to systemPackages to avoid this happening. I've also had some graphical glitches, not sure how to reproduce them though.

Hmm, that’s weird issue, I will investigate. No graphical glitches here.

> The natural scrolling setting seems to have no effect, and seems to be in effect regardless of how I set the switch in the settings.

Interesting, I see the opposite. Natural scrolling using mouse is disabled even when I enable it. Touchpad switch works correctly, though.
