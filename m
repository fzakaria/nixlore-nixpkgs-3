From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: preserve overrideScope on override
Date: Tue, 28 Feb 2017 11:00:03 +0000
Message-ID: <9336.c283009438@nixpkgs.nixlore.dev>
In-Reply-To: <9336@nixpkgs.nixlore.dev>
References: <9336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9336#issuecomment-283009438
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti yes still:

```
 $ git pull; nix-build -E 'with (import ./. {}); (haskellPackages.acme-realworld.override {}).overrideScope (self: super: {})'
Already up-to-date.
error: attribute ‘overrideScope’ missing, at (string):1:23
```

How should that patch fix this? The issue is that `overrideScope` ìs not added "under" `callPackage`, but instead is added directly to the *result* of `callPackage`. So `callPackage` doesn't know about the extra attribute, and the `override` function will no re-add it after re-calling the package with new arguments,
