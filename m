From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce hydra errors
Date: Wed, 13 May 2015 14:43:54 +0000
Message-ID: <7830.c101693508@nixpkgs.nixlore.dev>
In-Reply-To: <7830@nixpkgs.nixlore.dev>
References: <7830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7830#issuecomment-101693508
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how Hydra can assume that an assertion failure is "intended". For instance, if I have a Hydra job with

```
buildInputs = [ libfoo ];
```

and now somebody else changes libfoo so that it causes an assertion failure, I would like to know about it.

I think this can only be addressed in `release-lib.nix`, where we can catch evaluation errors specifically for jobs in the Nixpkgs jobset.
