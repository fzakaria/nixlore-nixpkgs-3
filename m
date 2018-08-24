From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.timezone: set TZ to :/etc/localtime
Date: Fri, 24 Aug 2018 01:34:55 +0000
Message-ID: <23078.c415623922@nixpkgs.nixlore.dev>
In-Reply-To: <23078@nixpkgs.nixlore.dev>
References: <23078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23078#issuecomment-415623922
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anything blocking this from either an in-extremis merge for 18.09 or an early merge for 19.03?

I'm don't have the required knowledge about glibc to confirm the speed assertions, neither the setup to test, but [reading the appropriate manual section](http://www.gnu.org/software/libc/manual/html_node/TZ-Variable.html) confirms this approach seems implemented right

> The third format looks like this:
>
>  * `:characters`
>
> Each operating system interprets this format differently; in the GNU C Library, characters is the name of a file which describes the time zone.
>
>If the `TZ` environment variable does not have a value, the operation chooses a time zone by default. In the GNU C Library, the default time zone is like the specification ‘`TZ=:/etc/localtime`’ (or ‘`TZ=:/usr/local/etc/localtime`’, depending on how the GNU C Library was configured; see Installation). Other C libraries use their own rule for choosing the default time zone, so there is little we can say about them.
