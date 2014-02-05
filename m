From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: provide a default pager for "psql"
Date: Wed, 05 Feb 2014 19:02:44 +0000
Message-ID: <1681.c34224758@nixpkgs.nixlore.dev>
In-Reply-To: <1681@nixpkgs.nixlore.dev>
References: <1681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1681#issuecomment-34224758
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: IMHO, the dependency on "less" _is necessary_. "psql" depends on a pager, and "less" is a reasonable default that doesn't increase the closure size in any noticeable way.

Why do we want it (the dependency)? I would say "because the closure should reflect the runtime dependencies of the package".

As for the $EDITOR example, I agree we shouldn't make everyone that needs $EDITOR depend on emacs. But why not provide a working default (as fallback, when $EDITOR is unset), say, "nano"?

```
$ du -shc $(nix-store -qR $(nix-build -A nano))
5.0M    /nix/store/da2kibkacm3krlyrnpazi9r21md6h0dr-linux-headers-3.7.1
35M     /nix/store/q784x64hp3nwdxx7lbgb16f74i2bhxxk-glibc-2.18
3.5M    /nix/store/qw7vn33jcv1yfsfdw19ic5r2jlqk68w3-bash-4.2-p45
14M     /nix/store/9ixnhyfnypvh85pr6qx8a5cljc6q2ya0-ncurses-5.9
1.9M    /nix/store/w5jyvj4rv99s5gq7sbid64ap03j8yjis-nano-2.3.2
58M     total
```

I'd be quite surprised if there are packages that need $EDITOR where adding "nano" would result in a noticeable increase in the closure size.

@ocharles: Maybe virtual packages is a possibility, but I'm currently happy with this solution. Hm, never heard about Exherbo before. Note to self: read up and compare with nix.
