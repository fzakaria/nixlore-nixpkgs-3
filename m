From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to auto-mount drive as user, not root?
Date: Wed, 20 Feb 2019 09:00:05 +0000
Message-ID: <55807.c465485321@nixpkgs.nixlore.dev>
In-Reply-To: <55807@nixpkgs.nixlore.dev>
References: <55807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55807#issuecomment-465485321
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error: Invalid argument

You must include those things in the manual. The manual’s job is to get a
user’s system set up and configured for every-day use. Don’t be
short-sighted.
On Fri, Feb 15, 2019 at 4:26 AM Christoph Neidahl <notifications@github.com>
wrote:

> I believe this does not necessarily need to be included in the manual, as
> mounting options are not a NixOS-specific thing.
>
> are dmask and fmask directory permission mask and file permission mask?
>
> yes, see man 8 mount, search for dmask
>
> the options list should not be separated by commas ,.
>
> indeed.
>
> options = [ "uid=1000" "gid=1000" "dmask=007" "fmask=117" ];
>
> the mounted drives are read-only. Is this intentional? i.e. can I change
> the permissions or is this a filesystem driver limitation?
>
> iirc if you have mounted a Windows 8 (and up) system partition, it's
> likely that you still need to turn off Windows' Fast Boot and Hibernation
> behaviour.
> <https://www.linuxuprising.com/2019/01/fix-windows-10-or-8-partition-mounted.html>
>
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/55807#issuecomment-463987455>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ABAooiEzrWa-97n076PNJKCB35fOLDDFks5vNotYgaJpZM4a9LL1>
> .
>
--
Ryan Johnson
