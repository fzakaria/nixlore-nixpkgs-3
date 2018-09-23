From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 17:25:07 +0000
Message-ID: <47222.c423832640@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423832640
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314: Hm, looking at that one, it looks a bit too fuzzy to me, for example it will return success if you have a text file like this:

```
ELF file headers
----------------

...
```

So IMHO something like `printf '\x7fELF' | cmp -s -n 4 - "$1"` is a better test (although it needs to fork off to an external command).
