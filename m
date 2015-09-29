From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolisp, ccl and sbcl improvements
Date: Tue, 29 Sep 2015 20:21:06 +0000
Message-ID: <10104.c144180650@nixpkgs.nixlore.dev>
In-Reply-To: <10104@nixpkgs.nixlore.dev>
References: <10104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10104#issuecomment-144180650
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, that's trickier. How about `{ stdenv, ... sbclBootstrap, customBootstrap ? null }:` and:

```
let
  sbclBootstrapHost =
    if customBootstrap != null then
      customBootstrap
    else
      "${sbclBootstrap}/bin/sbcl --disable-debugger --no-userinit --no-sysinit"
in
  [rest of expression]
```

Does that feel OK?
