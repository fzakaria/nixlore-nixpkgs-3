From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce suspend hibernate gone
Date: Sat, 07 Sep 2013 18:08:41 +0000
Message-ID: <940.c24006482@nixpkgs.nixlore.dev>
In-Reply-To: <940@nixpkgs.nixlore.dev>
References: <940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/940#issuecomment-24006482
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sergey Mironov notifications@github.com writes:

>   сен 07 18:02:44 greyblade upowerd[4397]: libgcc_s.so.1 must be
> installed for pthread_cancel to work
> 
> That's why..

Don't be so sure about that.
The pthread_cancel warning shows up a whole lot more in nixos.
For example wine shows it, and heimdall. But they still work.

Usually, the message shows up on application exit (canceling other
threads to give them a moment to clean up).

So I think it's more likely that upowerd has a different issue, but
shows this message when it exits.

> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/940#issuecomment-24006386
