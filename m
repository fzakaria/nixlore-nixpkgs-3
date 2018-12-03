From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] konsole: fix arrow keys
Date: Mon, 03 Dec 2018 15:05:35 +0000
Message-ID: <51412.c443741617@nixpkgs.nixlore.dev>
In-Reply-To: <51412@nixpkgs.nixlore.dev>
References: <51412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51412#issuecomment-443741617
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% familiar with how KDE apps are built , I arrived at this fix
by looking at the source for QT (my original intention was to patch that,
but that didn't turn out to be needed).

If there is a KDE- or QT-specific way to handle this sort of thing, I'm all
ears. All I know is that this fix works (using it on my personal laptop:
https://github.com/Synthetica9/configuration.nix/commit/336cccf272867b17889bf2646c1b2c8cc74e4241
and I haven't encountered any problems yet)

On Mon, 3 Dec 2018, 15:41 Michael Peyton Jones, <notifications@github.com>
wrote:

> Is this the right fix? If Konsole does indeed look in XDG_DATA_DIRS then
> it's just a matter of making sure all the relevant stuff gets linked into
> the profile, since that already goes in XDG_DATA_DIRS. But that's
> somewhat tricky, since currently we can only decide to link in subdirs of
> share in a module.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/51412#issuecomment-443732823>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AGv3pwmoF1IwnwuJkuBWQe2yRc9dy47Rks5u1TgKgaJpZM4Y9pji>
> .
>
