From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: make it work with newer requests2
Date: Tue, 11 Oct 2016 08:47:59 +0000
Message-ID: <19442.c252850228@nixpkgs.nixlore.dev>
In-Reply-To: <19442@nixpkgs.nixlore.dev>
References: <19442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19442#issuecomment-252850228
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparing versions  like that is very error prone and shouldn't be done.
```
>>> "2.3.1" > "10.1.1"
True
```
Instead
``` py
>>> from distutils.version import LooseVersion, StrictVersion
>>> LooseVersion("2.3.1") < LooseVersion("10.1.2")
True
>>> StrictVersion("2.3.1") < StrictVersion("10.1.2")
True
```
http://stackoverflow.com/questions/11887762/compare-version-strings
