From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add overrideDerivation to makeOverridable. Closes #4017
Date: Mon, 15 Sep 2014 17:02:52 +0000
Message-ID: <4033.c55622242@nixpkgs.nixlore.dev>
In-Reply-To: <4033@nixpkgs.nixlore.dev>
References: <4033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4033#issuecomment-55622242
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman, Ah, I see. Thanks.

Finally this works:

```
    packageOverrides = pkgs: {
        qemu = pkgs.qemu.overrideDerivation (attrs: {
          patches = attrs.patches ++ [ ./qemu-increase-max-serial-ports.patch ];
        });
    };
```

That is, there is no more "blow up" because of reference to qemu.override in all-packages.nix.

+1 for merging. (And we'll have to update documentation that mentions overrideDerivation.)
