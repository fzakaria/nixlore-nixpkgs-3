From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 12 Jul 2019 12:33:08 +0000
Message-ID: <43795.c510869368@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-510869368
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stack` users [noticed](https://twitter.com/_m_b_j_/status/1140747963888754688) that the static stack executable (which is built with the approach from this ticket) is much smaller than the dynamic one:

@mbj said:

> This is unexpected:
>
> ```
> 30M     stack-2.1.1-linux-x86_64-static/stack
> 65M     stack-2.1.1-linux-x86_64/stack
> ```
To answer the question of "why" in more detail (summarising results from some other places):

See https://github.com/NixOS/nixpkgs/issues/43795 at the end of the issue description, section `Why is static linking desirable?`

> Statically linked executables are smaller (up to 4x in our mesurements), mostly because GHC's `-split-sections` has way more effects with them (for unknown reason for now).

One can observe that a lot more Haskell functions are removed from the final binary when linking statically.

Concrete example: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-404991055

Run this to see which functions it managed to eliminate:
```
diff -u <(curl -sL https://github.com/NixOS/nixpkgs/files/2194577/blank-me-up-symbols-crossSystem-musl.txt) <(curl -sL https://github.com/NixOS/nixpkgs/files/2194578/blank-me-up-symbols-pkgsMusl.txt)
```
Tons of `warp`, `vector`, and so on functions.

I would still like to know _why_ it can remove the symbols this way (better than non-static `-split-section`).
