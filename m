From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing nixos.tests.gnome3 tests block channel update
Date: Sat, 09 Jun 2018 08:18:30 +0000
Message-ID: <41616.c395950520@nixpkgs.nixlore.dev>
In-Reply-To: <41616@nixpkgs.nixlore.dev>
References: <41616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41616#issuecomment-395950520
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea. I will not be able to debug this anytime soon. Can we switch to
lightdm for now?

On Sat, 9 Jun 2018, 10:12 xeji, <notifications@github.com> wrote:

> After some experiments I don't think there's a problem with the test
> itself. https://hydra.nixos.org/build/75538093 fails because the gnome3
> session reproducibly fails to start in a VM with the slim display manager
> (which is the default used in the test), while it works fine with lightdm
> and gdm. Don't know why yet, the logs don't tell much.
> @jtojnar <https://github.com/jtojnar> maybe you have an idea ?
>
> I did my experiments on the same revision as the hydra test failure.
> Cannot test this on current master as some gnome3 packages currently fail
> to build, so these will have to be fixed first.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/41616#issuecomment-395950234>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AArCY6DOso3PTGo4dPjpZHHicQwR0uo-ks5t64OLgaJpZM4Udzbp>
> .
>
