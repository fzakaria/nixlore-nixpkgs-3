From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideScope on haskell-ng packages only passes in Haskell package arguments
Date: Sun, 08 Feb 2015 13:08:43 +0000
Message-ID: <6192.c73410092@nixpkgs.nixlore.dev>
In-Reply-To: <6192@nixpkgs.nixlore.dev>
References: <6192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6192#issuecomment-73410092
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, here is the problem: https://github.com/peti/nixpkgs/commit/bbb422af92305137a12e898c406a3b11371c264c fixes the scope lookup, but with that patch applied `nix-env` generates lots of warning because of freaky memory consumption:

```
$ nix-env -qaP -A haskellngPackages 2>&1 | head -n 10
GC Warning: Repeated allocation of very large block (appr. size 192512):
        May lead to memory leak and poor performance.
GC Warning: Repeated allocation of very large block (appr. size 192512):
        May lead to memory leak and poor performance.
GC Warning: Repeated allocation of very large block (appr. size 188416):
        May lead to memory leak and poor performance.
GC Warning: Repeated allocation of very large block (appr. size 307200):
        May lead to memory leak and poor performance.
GC Warning: Repeated allocation of very large block (appr. size 192512):
        May lead to memory leak and poor performance.
```

So what do we do now? :confused:
