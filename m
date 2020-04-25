From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keeps suspending on unstable
Date: Sat, 25 Apr 2020 21:18:06 +0000
Message-ID: <42053.c619441963@nixpkgs.nixlore.dev>
In-Reply-To: <42053@nixpkgs.nixlore.dev>
References: <42053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-619441963
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately belief doesn't help with my laptop going to sleep after I
leave something running... This started since I upgraded to 20.03.
I've just tried:
      /run/current-system/sw/bin/xset -dpms
      /run/current-system/sw/bin/xset s off

But I haven't had a chance to test it yet.

On Sat, 25 Apr 2020 at 20:47, worldofpeace <notifications@github.com> wrote:

> Setting
>
> services.xserver.displayManager.gdm.autoSuspend = false;
>
> should fix this until upstream sorts this out with a proper interface.
>
> And for lightdm?
>
> I believe lightdm and GDM will have nothing in common, so it wouldn't be
> this issue for lightdm.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-619431510>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAWJWSWYLQETUEVCX7DNPX3ROM43TANCNFSM4FFC4B4Q>
> .
>
