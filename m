From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: Add lightdm and lightdm-gtk-greeter
Date: Fri, 26 Apr 2013 07:12:33 +0000
Message-ID: <420.c17058608@nixpkgs.nixlore.dev>
In-Reply-To: <420@nixpkgs.nixlore.dev>
References: <420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420#issuecomment-17058608
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I didn't mention it, but at every logout/login I do, there is a new line
in "systemctl suspend" that tells me:

```
User lightdm is logged in on seat0.
User lightdm is logged in on seat0.
User lightdm is logged in on seat0.
Please retry operation after closing inhibitors and logging out other users.
Alternatively, ignore inhibitors and users with 'systemctl suspend -i'.
```

Suspending with '-i' works fine.

I'm interested in lightdm to allow doing multiple launches of X servers (in vc8,
vc9, ...). If anyone does any progress in that direction, great!

On Thu, Apr 25, 2013 at 11:56:22AM -0700, Vladimír Čunát wrote:

> I tried to fix it by updating https://github.com/vcunat/nixpkgs/tree/vlada/lightdm (there was a commit that should fix it), but somehow lightdm still can't find logind and it's the same... I don't know what's the problem.
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/420#issuecomment-17033621
