From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot live cd
Date: Mon, 09 Feb 2015 17:28:42 +0000
Message-ID: <6265.c73551048@nixpkgs.nixlore.dev>
In-Reply-To: <6265@nixpkgs.nixlore.dev>
References: <6265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6265#issuecomment-73551048
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I wonder if that udev settling is needed when the file exists, maybe it
should be behind a "if try is 20" test.

Also note that the lvm error message is probably due to the fd3 magic used
for reading the fsinfo:
https://github.com/NixOS/nixpkgs/blob/80a85541d557df23a01f578aaf31e9777a894add/nixos/modules/system/boot/stage-1-init.sh#L313-L318

On Mon Feb 09 2015 at 6:21:48 PM Wout Mertens wout.mertens@gmail.com
wrote:

> I think
> https://github.com/NixOS/nixpkgs/blob/80a85541d557df23a01f578aaf31e9777a894add/nixos/modules/system/boot/stage-1-init.sh#L348-L361
> is somewhat wrong... it should either try forever or fail obviously after
> 20 tests.
>
> Right now it just continues after 20 tests, as can be seen by the 20 lvm
> error messages.
>
> So the problem is that USB doesn't come online (where it's expected/at
> all) and the stage 1 doesn't make that problem obvious.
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
> > > https://github.com/NixOS/nixpkgs/blob/master/nixos/
> > > modules/system/boot/stage-1-init.sh
> > >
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
