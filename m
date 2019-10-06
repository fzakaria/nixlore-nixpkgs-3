From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Sun, 06 Oct 2019 11:24:11 +0000
Message-ID: <68135.c538737593@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-538737593
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've encountered the miss tagging, this is something else. With miss
tagging you normally get a sum error claiming it has been tampered with.
Here you appear to get a unique hash every pull, caused by a changing sumdb
proof (which shows up in the on disk files). The underlying dependencies
don't seem to be changing.

On Sun, Oct 6, 2019, 02:15 Wael Nasreddine <notifications@github.com> wrote:

> @c00w <https://github.com/c00w> Got it, thank you for bringing me up to
> speed.
>
> If one of the dependencies was re-tagged upstream, it could lead to a
> mismatch between what's cached and what's coming direct. Not everyone
> treats tags as immutable, I guess Git needs to force it to be this way! See
> discussion here kubernetes/test-infra#13918 (comment)
> <https://github.com/kubernetes/test-infra/pull/13918#issuecomment-522624183>
> .
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/68135?email_source=notifications&email_token=AADWWN4HZJI2Z5QW6V4FIG3QNF66XA5CNFSM4IT4OFE2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEAOCMOI#issuecomment-538715705>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWWN3HM6C5NSLIL7Y3SZDQNF66XANCNFSM4IT4OFEQ>
> .
>
