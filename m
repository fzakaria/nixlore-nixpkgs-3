From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Thu, 02 Apr 2020 03:21:14 +0000
Message-ID: <79877.c607599053@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-607599053
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that actually in one rare case this decreases error clarity. Namely when you do a `callPackage` with a function directly, not with a path, e.g.
```nix
callPackage ({ foo }: {}) {}
```

Previously this threw the error
```
error: anonymous function at /home/infinisil/src/nixpkgs/cp.nix:4:21 called without required argument 'foo', at /home/infinisil/src/nixpkgs/lib/customisation.nix:69:16
```

whereas currently with this PR it's just 
```
error: Function called without required argument "foo"
```

I have now submitted a PR to Nix that will allow this error to be improved with location info: https://github.com/NixOS/nix/pull/3468, after which the error can look like
```
error: Function called without required argument "foo" at /home/infinisil/src/nixpkgs/cp.nix:4
```

In addition, that PR will allow line-specific error messages even when files are passed (which wouldn't be possible otherwise).

Once that PR is merged, I'll extend this one with a patch to support it.
