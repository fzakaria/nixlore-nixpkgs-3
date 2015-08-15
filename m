From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error installing python2.7-pandas-0.16.2 package
Date: Sat, 15 Aug 2015 19:27:01 +0000
Message-ID: <9207.c131430912@nixpkgs.nixlore.dev>
In-Reply-To: <9207@nixpkgs.nixlore.dev>
References: <9207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9207#issuecomment-131430912
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the output of `locale -a`?

It tries to determine the available locales. If `locale -a` fails, it will return `None`, failing the test.
https://github.com/pydata/pandas/blob/v0.16.2/pandas/util/testing.py#L279

I don't think it is, but it might be related:
https://github.com/pydata/pandas/issues/10471

New location of the specific test upstream is:
https://github.com/pydata/pandas/blob/master/pandas/tests/test_testing.py
It doesn't appear to be changed. Couldn't find anything else about this issue either so I guess that either they don't know about the issue, or it's related to our package/Nix.
