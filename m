From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Mon, 09 Feb 2015 17:28:43 +0000
Message-ID: <6265.c73551052@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-73551052
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I mean, the stage 1 can't know that you are using a USB storage device
for the NixOS iso before the USB device with the label NIXOS_ISO comes up.
It was intended to be a cd. The worst part for me is that I don't even have
keyboard access (since xhci is broken) on the machines which fail so I
can't really troubleshoot.
On Feb 9, 2015 9:22 AM, "Wout Mertens" notifications@github.com wrote:

> I think
>
> https://github.com/NixOS/nixpkgs/blob/80a85541d557df23a01f578aaf31e9777a894add/nixos/modules/system/boot/stage-1-init.sh#L348-L361
> is somewhat wrong... it should either try forever or fail obviously after
> 20 tests.
>
> Right now it just continues after 20 tests, as can be seen by the 20 lvm
> error messages.
>
> So the problem is that USB doesn't come online (where it's expected/at all)
> and the stage 1 doesn't make that problem obvious.
>
> On Mon Feb 09 2015 at 6:18:21 PM William A. Kennington III <
> notifications@github.com> wrote:
>
> > I noticed a bug in new kernels regarding xhci bus initialization so the
> > USB
> > device never comes up. As far as I can tell this only affects haswell on
> > 3.18+ kernels.
> > On Feb 9, 2015 9:10 AM, "lethalman" notifications@github.com wrote:
> >
> > > As I read the code of the stage-1:
> >
> > https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh
> >
> > > It seems like that file either doesn't exist under /mnt-root/iso or the
> > > wrong /dev/root gets mounted.
> > >
> > > —
> > > Reply to this email directly or view it on GitHub
> > > https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-73547518.
> >
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-73549053.
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-73549801.
