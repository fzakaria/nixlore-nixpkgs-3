From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable old pythons' wide builds
Date: Wed, 06 May 2015 09:33:50 +0000
Message-ID: <7724.c99397841@nixpkgs.nixlore.dev>
In-Reply-To: <7724@nixpkgs.nixlore.dev>
References: <7724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7724#issuecomment-99397841
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIkipedia is probably enough: [UTF-16](http://en.wikipedia.org/wiki/UTF-16)
Also, the PEP about the changes in recent Pythons [pep 393](https://www.python.org/dev/peps/pep-0393/#deprecations-removals-and-incompatibilities)

Be aware of the difference between UTF-16 and UCS2 (basically, Python narrow builds only support UCS2... UCS2 is fixed width and doesn't support the full set of Unicode codepoints. UTF-16 supports all of them, but is variable width and thus require linear time to, for example, count the number of codepoints in a string)

A simple example showcasing the difference (python2 is current Nix's python27, /usr/bin/python2 is Ubuntu's)
```
dario@curie ~> python2 -c "import sys; print sys.maxunicode; print len(unichr(0x10330))"
65535
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ValueError: unichr() arg not in range(0x10000) (narrow Python build)
dario@curie ~ [1]> /usr/bin/python2 -c "import sys; print sys.maxunicode; print len(unichr(0x10330))"
1114111
1
```
