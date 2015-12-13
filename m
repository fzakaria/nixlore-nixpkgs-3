From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: output improvements
Date: Sun, 13 Dec 2015 09:25:58 +0000
Message-ID: <11671.c164241911@nixpkgs.nixlore.dev>
In-Reply-To: <11671@nixpkgs.nixlore.dev>
References: <11671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11671#issuecomment-164241911
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like your idea! I guess originally the script was supposed to print only the hash on stdout. Now it prints a bit more (that's partly my fault I think):

```
$ nix-prefetch-git https://github.com/user/repo 2>/dev/null
git revision is f5398075290171eb18760aac7e6067211400d67f
Commit date is 2015-12-08 22:50:24 +0100
74c27aec2b447809a6f6e15fda438811c70b6824569f55fda97fa7929f2e7ed2
```

But it prints a lot to stderr, especially for big repos with lots of refs. But it may come in handy when debugging, so not sure if we should remove that...

About about changing the _default_ output format, not so sure. Maybe it should be configurable?

Suggestion:

```
  -o --output=STRING       Change output mode (simple, shell, nix, json)
```

simple prints just the hash. shell prints

```
REV="abcd1234"
HASH="2137..."
```

and the rest should be self explanatory.

Thoughts?
