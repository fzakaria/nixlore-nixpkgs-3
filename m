From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: use html5lib 1.0b8
Date: Sat, 11 Feb 2017 16:21:38 +0000
Message-ID: <21543.c279156781@nixpkgs.nixlore.dev>
In-Reply-To: <21543@nixpkgs.nixlore.dev>
References: <21543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21543#issuecomment-279156781
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor thanks for that suggestion, sadly it solved not my problem:

if I boot into "ee52e98" flexget runs without errors and works.
if I get beautifulsoup and html5lib errors.

As far as I understand that bug, the problem is that html5lib got updated. So if a "pinning" of a older flexget version dont pinns all its dependencies back to that old versions too? pinning hmtl5lib itself back might be the solution?

But that changes nothing:

```
    (let
       oldpkgs = import (fetchTarball https://github.com/NixOS/nixpkgs/archive/ee52e98.tar.gz) {};
     in
       oldpkgs.python27Packages.html5lib
     )
```

And when I try to pin the htm5lib_0_9999999 version whatever that means, I get following error:

error: attribute ‘html5lib_0_9999999’ missing
