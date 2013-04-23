From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slim: Blank screen after logging in and out twice
Date: Tue, 23 Apr 2013 07:17:03 +0000
Message-ID: <483.c16842994@nixpkgs.nixlore.dev>
In-Reply-To: <483@nixpkgs.nixlore.dev>
References: <483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483#issuecomment-16842994
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Apr 23, 2013 at 12:13:00AM -0700, James Cook wrote:

> If I do the following:
> - Boot NixOS
> - Log in (I'm using the default display manager -- slim?)
> - Log out
> - Log in
> - Log out
>   Then I don't see another login screen, and instead see either:
> - A blank screen, slightly blue-ish, with the cursor showing, or
> - One of the virtual text consoles (i.e. the X server doesn't even start again).
> 
> I tested this with nixpkgs 43dfc29 (April 22) and nixos 7a71320 (April 21), and also saw the same behaviour when trying out https://github.com/NixOS/nixpkgs/pull/471 .
> 
> My Xorg.0.log doesn't have anything that catches my attention: http://pastebin.com/HngSYbeY .

Can you check with 'top' in another console, if system-logind is in an infinite
loop or something like that?

I don't login twice often, but I remember as if I had seen this.
