From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Sat, 28 Apr 2018 11:53:59 +0000
Message-ID: <28029.c385169490@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-385169490
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after some more investigation this is not as scary as I though. I mixed up i686 and x86_64 evaluations a bit, so

> pkgs/development/libraries/a52dec/default.nix

only needs

```
  hardeningDisable = stdenv.lib.optional stdenv.isi686 "pic";
  # with the above removed
  # doCheck fails 1 out of 1 tests with "BAD GLOBAL SYMBOLS"
```

to pass (and that's likely a bug in the tests themselves) and ilmbase seems to be broken on i686 (which is kinda scary since wine depends on it), but it's not hardenings' fault.

It is still the case that many packages broke with `-Wformat-security`, but I got sweating here thinking that format hardening could make a difference in tests. But it does not. Good.

Then, I think, this PR needs no follow-ups in that regard.
