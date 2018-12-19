From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ttyrec: open(fd, O_RDWR): Bad address
Date: Wed, 19 Dec 2018 14:05:55 +0000
Message-ID: <52491.c448607552@nixpkgs.nixlore.dev>
In-Reply-To: <52491@nixpkgs.nixlore.dev>
References: <52491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52491#issuecomment-448607552
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May need some more investigation/touching up for use in nixpkgs proper,
but building it differently (modelled after either void or debian)
at least gets it to run for me without the mentioned error?

Might be worth a shot? If so we can sort out how to do this in master...

Debian patches version:
https://github.com/dtzWill/nixpkgs/blob/22f0dd07105a5f8961e22965a9eac0b9c354e057/pkgs/tools/misc/ttyrec/default.nix

And look at parent commit or two for less patch-intensive approach using
touchups used by void.

Hope this helps :)

~Will

On Wed, 19 Dec 2018 03:43:45 -0800, David Kleuker <notifications@github.com> wrote:
> I have read:
>
> >ttyrec fails to properly record any terminal size other than 80x24 and it has issues with glitching
>
> so i tried it in a terminal with that resolution, but still got the same problem. Seems like the tool is just too old.
>
> ```
> [davidak@ethmoid:~]$ resize
> COLUMNS=80;
> LINES=24;
> export COLUMNS LINES;
> 
> [davidak@ethmoid:~]$ ttyrec 
> open(fd, O_RDWR): Bad address
> ```
>
> --
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/52491#issuecomment-448566019Non-text part: text/html
