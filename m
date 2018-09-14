From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] findutils: disable a bogus test
Date: Fri, 14 Sep 2018 20:01:35 +0000
Message-ID: <46669.c421469165@nixpkgs.nixlore.dev>
In-Reply-To: <46669@nixpkgs.nixlore.dev>
References: <46669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46669#issuecomment-421469165
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more investigation I found that findutils ships their own ```gnulib``` which implements ```getdtablesize()``` using ```getrlimit()```. Latter doesn't work very well with older kernels with our ```glibc``` (perhaps too new). These two conditions seem to produce the test fail. I still think that the test itself is unnecessary, because the ```getdtablesize()``` is not used anywhere in the code that is actually run by user.
