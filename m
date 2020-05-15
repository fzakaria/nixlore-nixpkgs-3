From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland cannot be started if it is already running
Date: Fri, 15 May 2020 18:58:15 +0000
Message-ID: <87895.c629424908@nixpkgs.nixlore.dev>
In-Reply-To: <87895@nixpkgs.nixlore.dev>
References: <87895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87895#issuecomment-629424908
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Source, a sort of nebulous knowledge from having attentively watched and dogfooded this space for 18+ months, and https://github.com/swaywm/sway/wiki/Running-programs-natively-under-wayland. (It's a bit of a meme almost that `GDK_BACKEND` should not be manually set. It has more to do with what other apps are affected, and it does matter for the wrapper because firefox does launch other things)
Interesting how things change over time. I still remember that it was proposed to set that for the entire wayland session... I never had issues with it tho..

> From a quick look: (I want to look more later but I keep getting distracted)
> 
>     * `GDK_BACKEND` should not be set
>     * `MOZ_ENABLE_WAYLAND` should be set
>     * we should look at if libglvnd is actually needed, and if so, if it's specific to the Wayland build

The wrapper has grown to some monster that it shouldn't be.. There is so much stuff in there that probably only a few people use and some features that aren't even working anymore.


> IMO people are better off not using `firefox-wayland` and setting `MOZ_ENABLE_WAYLAND` for their session. I was actually a bit taken aback to realize people are still having all of these issues.

Then we just have to flip the variable in the wrapper? I still believe we want a wayland compatible version so users do not have to think about adding that to their environment and can just pick that package instead.

> Simply using `firefox` or `latest.firefox-nightly-bin` and `MOZ_ENABLE_WAYLAND=1` has been working well for me for sometime, with none of the sessions issues that seem to be reported with `firefox-wayland`, or the same issues from users that report setting `GDK_BACKEND` (both in and out of nixpkgs).

This was the first time I heard of that issue. I guess GH not pining maintainers (and users not really being able to tag packages) doesn't help with that either.
