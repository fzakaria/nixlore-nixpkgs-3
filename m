From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update from 16.03 to 16.09, problems with /var/setuid-wrappers
Date: Wed, 08 Mar 2017 11:08:19 +0000
Message-ID: <19862.c285013377@nixpkgs.nixlore.dev>
In-Reply-To: <19862@nixpkgs.nixlore.dev>
References: <19862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19862#issuecomment-285013377
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be easiest just to not switch paths. It's more pain than gain

On Wed, Mar 8, 2017, 12:07 Parnell Springmeyer <notifications@github.com>
wrote:

> The paths change due to the switch to using /run/wrappers/bin so you need
> to log back in to pick up the PATH changes. Does that fix the issue?
>
> How do we communicate this in a upgrade?
>
> On Wed, Mar 8, 2017, 4:29 AM teh <notifications@github.com> wrote:
>
> > @qknight <https://github.com/qknight> Using bash. To be clear: I added a
> > test case so we can fix. I also tested running as root wich works as
> > intended. @domenkozar <https://github.com/domenkozar>'s theory:
> >
> > It's just in the standard output. My hypothesis is, since you use sudo
> > it's not able to run the migration for the wrappers.
> >
> > seems to be correct - the combination of sudo and switch breaks
> >
> > —
> > You are receiving this because you were mentioned.
> > Reply to this email directly, view it on GitHub
> > <https://github.com/NixOS/nixpkgs/issues/19862#issuecomment-285005040>,
> > or mute the thread
> > <
> https://github.com/notifications/unsubscribe-auth/AAB3-gLP1UoKgk2rTDQ3p7rENFJ-LmMAks5rjoMAgaJpZM4KgJEG
> >
> > .
> >
> --
> Parnell Springmeyer
> 0xDCCF89258EAD874A
> <http://pgp.mit.edu/pks/lookup?op=get&search=0xDCCF89258EAD874A>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/19862#issuecomment-285013167>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAHtg_fEYW8pTD3W7jMK2JOJeXk4wRluks5rjovogaJpZM4KgJEG>
> .
>
