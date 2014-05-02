From: "klao" <klao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Fri, 02 May 2014 03:24:15 +0000
Message-ID: <2447.c41982276@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-41982276
X-GitHub-Login: klao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, let me add some perspective here.

The `TZ` environment variable is basically part of the libc interface. It's been supported since forever (and `TZDIR` only since glibc2); it is mentioned in POSIX, in various library man pages (eg. `strftime(3)`) and random utility man pages (like `date(1)`), while `TZDIR` is only mentioned in `tzset(3)`, and even there it's pretty unambiguous that:

This is the _intended_ API of libc wrt. time zone sensitive date-time functions:
- If `TZ` is unset, you get local wall clock time (implemented by consulting `/etc/localtime`)
- If `TZ` is set to one of two formats
  1. (Extended) POSIX (eg. `EST5EDT`), or
  2. A known 'Olson' location (eg. `America/New_York`)
  
  then you get the according behavior. The programmer doesn't have to know how supporting 'America/New_York' is implemented, he can just rely on that it is.

Admittedly, this is a very poor API (if you want to work with multiple time zones, you have to constantly `setenv` and `tzset`, which is not very thread friendly). But this is the only API, and it _is_ the API.

So, yeah, there is an implicit dependency between a program (or a script, or a user) that sets `TZ` and `tzdata`. But saying that they then should also set up `TZDIR` is putting the blame in the wrong place! (Just tell me, how should a generic script figure out what is the _system_ timezone directory, if it's not set up properly by the system?)
