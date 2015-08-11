From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.updateName: use a different mechanism
Date: Tue, 11 Aug 2015 18:35:41 +0000
Message-ID: <9203.c130006829@nixpkgs.nixlore.dev>
In-Reply-To: <9203@nixpkgs.nixlore.dev>
References: <9203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9203#issuecomment-130006829
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From programming point of view, the following pattern seems better to me, and it is used in nixpkgs on quite a few places:

``` nix
foo-var2 = appendToName "-var2" (foo.override { /* some feature specs */ });
```

It also has more "functional style" feeling for me. Currently I see no suitable implementation, though, if `overrideDerivation` is better avoided.
