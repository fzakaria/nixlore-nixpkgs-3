From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stdenv depcheck
Date: Mon, 25 Aug 2014 17:20:50 +0000
Message-ID: <3783.c53294745@nixpkgs.nixlore.dev>
In-Reply-To: <3783@nixpkgs.nixlore.dev>
References: <3783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3783#issuecomment-53294745
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be simpler and more maintainable to have a "disallowReferences" attribute. Then we could say (on stdenv-linux):

```
disallowReferences = [ bootstrapTools ];
```

I'm nervous about using `deepSeq` and `overrideDerivation` because they're pretty hacky.
