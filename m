From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Tue, 27 Jan 2015 12:33:38 +0000
Message-ID: <1424.c71640889@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-71640889
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, somehow using sh from PATH seems more troublesome than
creating a glibc+bash package (an approach that might also work on Darwin's
libSystem).

I was also thinking that it wouldn't solve
https://github.com/NixOS/nixpkgs/issues/2835 but that's just a matter of
running patchShebangs.

So basically I can't come up with any real objections :)

On Tue Jan 27 2015 at 1:14:00 PM Eelco Dolstra notifications@github.com
wrote:

> Yes, so this would only change behaviour during builds.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-71638671.
