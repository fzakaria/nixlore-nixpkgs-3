From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Add (optional) license white/blacklisting
Date: Thu, 22 Jan 2015 11:55:01 +0000
Message-ID: <5892.c71009869@nixpkgs.nixlore.dev>
In-Reply-To: <5892@nixpkgs.nixlore.dev>
References: <5892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5892#issuecomment-71009869
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite - some companies do not want to use e.g. free GPLv3 software so
they should be able to blacklist free licenses.

On Thu Jan 22 2015 at 12:27:26 PM Matthias Beyer notifications@github.com
wrote:

> I would do it this way:
> 
> (Pseudocode ahead!)
> 
> if (unfreeAllowed) then
>   if (packageBlacklisted? pkg)
>     fail
>   else install pkg
> else # if unfree not allowed
>   if (packageWhitelisted? pkg)
>     install pkg
>   else fail
> endif
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5892#issuecomment-71006957.
