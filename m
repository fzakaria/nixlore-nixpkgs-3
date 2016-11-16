From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/make-disk-image: performance regression since 16.03
Date: Wed, 16 Nov 2016 21:12:07 +0000
Message-ID: <20471.c261073340@nixpkgs.nixlore.dev>
In-Reply-To: <20471@nixpkgs.nixlore.dev>
References: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-261073340
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is however an inefficiency with:

```
fixing missing hash on ‘/nix/store/8jwqlpyxp5c2rl5g7yspdfbh58dsciwx-xz-5.2.2’
updating size field on ‘/nix/store/8jwqlpyxp5c2rl5g7yspdfbh58dsciwx-xz-5.2.2’ to 328320
```

Essentially we don't yet have the ability to create a valid nix store inside a qemu VM that contains the transitive closure of some derivation on the mother system. The thing will boot and be normally usable, but nix operations will not recognize these packages without this step:

https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-disk-image.nix#L74-L76

And that step takes time…

Still doesn't explain how you get to 35 minutes. How long does it take you to build it the second time around after a trivial config change?
