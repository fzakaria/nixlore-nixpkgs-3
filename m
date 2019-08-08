From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: add patch to debug transient issue
Date: Thu, 08 Aug 2019 09:47:53 +0000
Message-ID: <65802.c519449631@nixpkgs.nixlore.dev>
In-Reply-To: <65802@nixpkgs.nixlore.dev>
References: <65802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65802#issuecomment-519449631
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I don't think that really means unlimited.

Can you try disabling the "heuristic" as well with
```
echo 2 > /proc/sys/vm/overcommit_memory
```
? At least that would conclusively proof that it is overcommit related.

> In any case, can you see any disadvantage in pushing something similar to the diff I posted to nixpkgs master?

No, not at all. Its just that that feels like patching up the symptoms without understanding the cause. With our current best hypothesis, this could happen just as well in any other package that makes heavy use of parallelism and maybe uses subprocesses. If that were the case, people would have to debug it anew every time if we only fix it locally.

But lacking any better option, that is what I'll do. At least its very unlikely to happen during normal sage usage (as opposed to tests) because I don't think there is a situation where it would spawn multiple jmol subprocesses at the same time.
