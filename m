From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: make symlinks in `/etc` relative (except `/etc/static`)
Date: Sun, 24 Feb 2019 00:37:34 +0000
Message-ID: <54980.c466718730@nixpkgs.nixlore.dev>
In-Reply-To: <54980@nixpkgs.nixlore.dev>
References: <54980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54980#issuecomment-466718730
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, 22 Feb 2019 23:41:14 -0800, Danylo Hlynskyi <notifications@github.com> wrote:
> @dtzWill you were correct.

:( I was hoping I'd missed something.

>
> I've spent a few hours trying to make this coversion `/etc/udev/rules.d` -> `../static/udev/rules.d` -> `/etc/static/udev/rules.d`, but failed. Perl explicitly warns that
> ```
> /etc/udev/../static/udev/rules.d
> ```> isn't same as
> ```
> /etc/static/udev/rules.d
> ```
> and none of it's primitives resolve `..` without taking symlink realpath. And realpath doesn't work, because `/etc/static` is itself tree of symlinks, so `/etc/static` realpath and `/etc/static/udev/rules.d` realpath are different.
>
> I tend to reverting this PR, until I can figure out what is the most appropriate way to fix this. :(

I've reverted it locally for this reason.
If this can't be sorted out perhaps the original goal
re:`/etc/os-release` can just be special-cased?

>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/54980#issuecomment-466626133Non-text part: text/html
