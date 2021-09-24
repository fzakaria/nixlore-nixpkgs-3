From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask patch reversion causing breakage in development mode
Date: Fri, 24 Sep 2021 03:35:31 +0000
Message-ID: <72345.c926317002@nixpkgs.nixlore.dev>
In-Reply-To: <72345@nixpkgs.nixlore.dev>
References: <72345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72345#issuecomment-926317002
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the approach of changing argv[0] for python programs seems to actually date back all the way to 24ef871e6a1c858af3f9984a5b526c83b24520ed, by @ctheune (and committed by @domenkozar).

fwiw, I copied the flask wrappers into another directory, made them refer to each other, and removed the part in the python preamble that sets argv[0], and it seemed to work _mostly_ fine; the most obvious problem is that flask apparently uses its argv[0] to refer to itself in usage messages (and I think this is quite common in python applications), so you get something like this:

```
$ ./a
Usage: c [OPTIONS] COMMAND [ARGS]...

  A general utility script for Flask applications.
```

(where `c` would in reality probably be `.flask-wrapped`) instead of `Usage: flask [OPTIONS] COMMAND [ARGS]...`
