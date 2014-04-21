From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad: fix segmentation fault while rendering
Date: Mon, 21 Apr 2014 17:44:20 +0000
Message-ID: <2329.c40956712@nixpkgs.nixlore.dev>
In-Reply-To: <2329@nixpkgs.nixlore.dev>
References: <2329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2329#issuecomment-40956712
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, the cgal package / URL is weird. I'm pretty sure you both actually tested the old 4.3 package, not 4.4. Look here:

```
$ git checkout origin/pr/2329
$ nix-build -A cgal
$ grep "CGAL_VERSION 4" result/include/CGAL/version.h
#define CGAL_VERSION 4.3
```

It's version still version 4.3.

See my notes from last cgal version bump in commit 97352b1342acb10c525ddb8ca9e5aa15ec21b372.
