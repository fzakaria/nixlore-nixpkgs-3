From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv preHook: only define $NIX_ENFORCE_PURITY if it hasn't yet been set
Date: Sat, 12 Mar 2016 11:32:29 +0000
Message-ID: <13583.c195720596@nixpkgs.nixlore.dev>
In-Reply-To: <13583@nixpkgs.nixlore.dev>
References: <13583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13583#issuecomment-195720596
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat thanks for pointing that out, I hadn't realised that syntax was for "unset or empty". But reading up on `man bash` I noticed something I never knew about this syntax:

> When not performing substring expansion, using the forms documented below (e.g., :-), bash tests for a parameter that is unset or null.  **Omitting the colon results in a test  only  for  a  parameter that is unset.**

So this actually works if you just drop the colon. Tested with:

```
$ export x=''
$ echo "${x:-default}"
default
$ echo "${x-default}"

$ echo "${y-default}"
default
```

So I've just pushed a new version of this PR which uses the `${NIX_ENFORCE_PURITY-1}` syntax.
