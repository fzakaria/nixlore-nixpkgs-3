From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Telega voip support
Date: Fri, 26 Feb 2021 00:40:20 +0000
Message-ID: <76779.c786327910@nixpkgs.nixlore.dev>
In-Reply-To: <76779@nixpkgs.nixlore.dev>
References: <76779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76779#issuecomment-786327910
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still can't get it to work mind you, but I feel that this is in a better shape than before.
> 
> @cab404 Could you take a look?

I've tried doing a test call and telega-server crashed.

```trace
#0  0x00007f551fa0633a in raise () from /nix/store/3wa1xwnfv8ada1za1r8m4vmsiz1jifqq-glibc-2.32-35/lib/libc.so.6
#1  0x00007f551f9f0523 in abort () from /nix/store/3wa1xwnfv8ada1za1r8m4vmsiz1jifqq-glibc-2.32-35/lib/libc.so.6
#2  0x00007f551f9f041f in __assert_fail_base.cold.0 () from /nix/store/3wa1xwnfv8ada1za1r8m4vmsiz1jifqq-glibc-2.32-35/lib/libc.so.6
#3  0x00007f551f9fed92 in __assert_fail () from /nix/store/3wa1xwnfv8ada1za1r8m4vmsiz1jifqq-glibc-2.32-35/lib/libc.so.6
#4  0x0000000000408251 in telega_voip_cmd(char const*) ()
#5  0x00000000004041e3 in stdin_loop(void*) ()
#6  0x0000000000403a55 in main ()
```

environment:
```bash
NIX_PATH=nixpkgs=. nix-shell -p 'emacsWithPackages(s: [s.telega])' --run "emacs -q --execute '((lambda() (load-library \"telega\") (telega)))'"
```
