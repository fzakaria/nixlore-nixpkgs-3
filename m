From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acl2: build standard library as well
Date: Sun, 02 Aug 2020 06:04:06 +0000
Message-ID: <85903.c667633216@nixpkgs.nixlore.dev>
In-Reply-To: <85903@nixpkgs.nixlore.dev>
References: <85903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85903#issuecomment-667633216
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I only did a brief test with one of the books, but it worked perfectly for me. Thanks!

Thanks for testing!

> Hm wait, a glucose wrapper is also an unconditional parameter to `mkDerivation`, no?

I see, so maybe the better thing is to put `glucose = ...` in an outer `let` expression and only refer to it in the `certifyBooks`-gated `buildInputs` extension list. I'll give that a try.
