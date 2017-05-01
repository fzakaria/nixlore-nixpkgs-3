From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Mon, 01 May 2017 15:52:27 +0000
Message-ID: <25304.c298359797@nixpkgs.nixlore.dev>
In-Reply-To: <25304@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298359797
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could put it in the tarball I guess but feedback loop time makes a
difference. People still won't ever notice if they wrote maitnainers
instead of maintainers (or home/website instead of homepage), as someone
else will probably notice the tarball is blocked and fix it. Of course we
can use more human ways of spreading the message around like adding
instructions for turning this on in the PR template but I'd rather default
to a mode that doesn't silently ignore silly mistakes if we can.

Anyway, I'm not near my computer now but will try to measure eval time
later, if Hydra isn't already doing it somewhere.
On Mon, May 1, 2017 at 11:47 Michael Raskin <notifications@github.com>
wrote:

> @copumpkin <https://github.com/copumpkin> speed of evaluation is
> something visible via nix-env -qa; and also nix-env -i which shouldn't be
> used ever but oh well…
>
> If you want a quick measurement, try measuring test-eval-release.sh, I
> think it should be a close proxy.
>
> By the way, maybe the check should be done inside the tarball build, like
> the warning checks? Tarball failures block the channel, so they do get
> noticed…
>
> (I did have to do some fixes because of this check being introduced, and I
> do like this check in general)
>
> —
> You are receiving this because you were mentioned.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298358688>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKP7_mIqhHowMeiigYamcK8ZADkyfJks5r1f6MgaJpZM4NMBSF>
> .
>
