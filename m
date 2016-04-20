From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre library is built without UTF8 support
Date: Wed, 20 Apr 2016 20:58:44 +0000
Message-ID: <14830.c212603759@nixpkgs.nixlore.dev>
In-Reply-To: <14830@nixpkgs.nixlore.dev>
References: <14830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14830#issuecomment-212603759
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexvorobiev, would you mind pasting the result of the command

```
nix-shell -p pcre --run "pcretest -C"
```

on your machine?

When I run that here, I get

```
PCRE version 8.38 2015-11-23
Compiled with
  8-bit support
  UTF-8 support
  Unicode properties support
  Just-in-time compiler support: x86 64bit (little endian + unaligned)
  Newline sequence is LF
  \R matches all Unicode newlines
  Internal link size = 2
  POSIX malloc threshold = 10
  Parentheses nest limit = 250
  Default match limit = 10000000
  Default recursion depth limit = 10000000
  Match recursion uses stack
```

..., so it looks like UTF support _is_ enabled by default.
