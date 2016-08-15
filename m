From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Mon, 15 Aug 2016 10:36:30 +0000
Message-ID: <12895.c239774027@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-239774027
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin,

Mentioned in http://www.psf.upfronthosting.co.za/issue27287

simplest repro:

```
$ python3.5 -c 'import os; os.forkpty()'
python3.5: command not found
```

Affects all version of the interpreter…

Rebuilding python with `hardeningDisable = [ "all" ];` does _not_ fix.
