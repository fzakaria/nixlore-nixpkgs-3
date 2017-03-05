From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs: allow packages to be marked insecure (this time with docs)
Date: Sun, 05 Mar 2017 14:07:09 +0000
Message-ID: <23130.c284230095@nixpkgs.nixlore.dev>
In-Reply-To: <23130@nixpkgs.nixlore.dev>
References: <23130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23130#issuecomment-284230095
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Profpatsch <notifications@github.com> writes:

> ```
> systemPackages = [
>   …
>   insecurePackages.somePkg
>   ];
> ```
I had considered this, and indeed implemented this method first.
However, I couldn't come up with a way to tell the user to install it.
Using the name of the package was an easy method.

e: did the user use `pkgs.foobar`? `mypkgs.foobar`?
`top.level.whatever.myconfig.what.am.i.doing.foobar`? Seemed tricky,
but maybe worth doing if we can make the documentation easier to
understand.
