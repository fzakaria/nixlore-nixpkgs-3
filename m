From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zoneminder auto-upgrades are not supported
Date: Thu, 25 Apr 2019 09:37:12 +0000
Message-ID: <54630.c486600980@nixpkgs.nixlore.dev>
In-Reply-To: <54630@nixpkgs.nixlore.dev>
References: <54630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54630#issuecomment-486600980
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ```zmupdate.pl``` is already part of the package - we just don't do anything with it and according to the comment in the header:

```
This script just checks what the most recent release of ZoneMinder is
at the the moment. It will eventually be responsible for applying and
configuring upgrades etc, including on the fly upgrades
```

But then of course it does have functionality for dealing with a number of changes.

So the short version - someone just has to write (and test) how it behaves when upgraded and ensure this runs. I am realistically not going to work on that right now though.
