From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtwebkit: fix path for libgdk-x11-2.0, it's in gtk2 apparently
Date: Tue, 30 Apr 2019 02:37:12 +0000
Message-ID: <60420.c487805647@nixpkgs.nixlore.dev>
In-Reply-To: <60420@nixpkgs.nixlore.dev>
References: <60420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60420#issuecomment-487805647
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 29 Apr 2019 10:07:34 -0700, Jan Tojnar <notifications@github.com> wrote:
> The same issue seems to have been there from the time Qt 5 was added,
>
> https://github.com/NixOS/nixpkgs/pull/1082/files#diff-985f9487cb048c1700c2b1383412c7f6R21
>
> It was probably taken from Qt 4. Most likely, whoever did the Qt packaging is not very familiar with GLib ecosystem and confused `gdk` (which has always been part of `gtk`) with `gdk-pixbuf`.
>
> Maybe even better would be removing the NSplugin support from qtwebkit, allowing us to drop the `gtk2` dependency. And we should do the same in webkitgtk – we [disabled it by default](https://github.com/NixOS/nixpkgs/commit/cfcb02214efccc1c4bdc5730b2b69f1b2953d395#diff-4f8047132dd1d49e3f9d07b835f7b163) a while ago.

Sounds good to me!
I started putting together this change,
but am unsure which bits you meant to have disabled.

If you have an somewhat clear idea of how this'd look,
(and assuming it's not any trouble!)
could you make a commit implementing this
and we can discuss/test from there?

Thanks! No worries if you don't have time :)

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/60420#issuecomment-487662773Non-text part: text/html
