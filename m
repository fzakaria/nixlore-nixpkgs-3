From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 16:21:17 +0000
Message-ID: <7214.c90130037@nixpkgs.nixlore.dev>
In-Reply-To: <7214@nixpkgs.nixlore.dev>
References: <7214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7214#issuecomment-90130037
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does cause a failure when building with clang. You can simply change to the following:

```
preConfigure = if (stdenv.cc.cc.isGNU or false) then ''
  ...
'' else null;
```

Which will only apply the flags if we're compiling with gcc.
