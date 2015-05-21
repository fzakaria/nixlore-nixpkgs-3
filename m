From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libncurses.so.5 link disappeared from ncurses derivation after "staging" merge
Date: Thu, 21 May 2015 09:27:55 +0000
Message-ID: <7810.c104194555@nixpkgs.nixlore.dev>
In-Reply-To: <7810@nixpkgs.nixlore.dev>
References: <7810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7810#issuecomment-104194555
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume the problem is that this line got dropped by ee78173b213059e6c885dc0c4d3bf4da7d3cb229:

```
        ln -svf lib''${lib}w.so.5 $out/lib/lib$lib.so.5
```

I'm also in favor of reverting ee78173b213059e6c885dc0c4d3bf4da7d3cb229, also because I don't really like the `configureFlags` handling style introduced in that commit.
