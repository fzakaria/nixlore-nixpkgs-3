From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: http-parser doesn't build with sandbox enabled
Date: Mon, 28 Sep 2015 14:49:19 +0000
Message-ID: <10091.c143765020@nixpkgs.nixlore.dev>
In-Reply-To: <10091@nixpkgs.nixlore.dev>
References: <10091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10091#issuecomment-143765020
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may just mean that we need to make the sandbox script that we generate more configurable. IIRC much of it is hardcoded, and it's super restrictive. 

But Apple's sandbox mechanism is quite flexible. I think if you run nix in verbose (or maybe debug) mode, it will print the sandbox script. 

Sent from my iPhone

> On Sep 27, 2015, at 23:06, Asko Soukka notifications@github.com wrote:
> 
> It seems that I can also add that to /etc/nix/nix.conf.
> 
> Now I get
> 
>   File "/nix/store/r496jzl2j8y5zwf0wpfnb4ych865cdss-python-2.7.10/lib/python2.7/multiprocessing/synchronize.py", line 75, in **init**
>     sl = self._semlock = _multiprocessing.SemLock(kind, value, maxvalue)
> OSError: [Errno 1] Operation not permitted
> builder for ‘/nix/store/7lcgphrkmi6cmdcy9wg2imwqjnl9ivxs-http-parser-2.5.0.drv’ failed with exit code 1
> And the following sandbox violation is logged:
> 
> 28.9.2015 9.04.10,000 kernel[0]: Sandbox: python2.7(86945) deny ipc-posix-sem /mp86945-0
> Is this no go with sandbox enabled?
> 
> —
> Reply to this email directly or view it on GitHub.
