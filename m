From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS system misconfiguration: ldconfig -p has exit status 1
Date: Fri, 23 Feb 2018 13:32:53 +0000
Message-ID: <35387.c368009827@nixpkgs.nixlore.dev>
In-Reply-To: <35387@nixpkgs.nixlore.dev>
References: <35387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35387#issuecomment-368009827
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also not sure what's best. I do know that if NixOS would be the only operating system in the world, that we would just delete the `-p` flag from ldconfig. 

Back in the real world lots of scripts seem to use the `-p` flag, although generally these scripts will only work on a single operating system anyway.

Result from searching for `"ldconfig -p"` on GitHub. 
```
13,033 code results
```

Since technically `the current cache` is undefined, `ldconfig -p` has https://en.wikipedia.org/wiki/Undefined_behavior and its current behavior (exiting with exitstatus 1) is valid too.

It would be nicer to have an empty cache, because then the program has no source of undefined behavior anymore.
