From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concatMap: reimplement using foldl'
Date: Wed, 10 Aug 2016 09:32:42 +0000
Message-ID: <17626.c238814772@nixpkgs.nixlore.dev>
In-Reply-To: <17626@nixpkgs.nixlore.dev>
References: <17626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17626#issuecomment-238814772
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is in `flatten`, not `concatMap`. The current version of `concatMap` is faster than yours because it doesn't have the quadratic behaviour of `++`. Replacing `flatten` with:

```
  flatten = x:
    if isList x
    then concatMap (y: flatten y) x
    else [x];
```

reduces the evaluation time of your example from 31.8s to 0.195s on my laptop.
