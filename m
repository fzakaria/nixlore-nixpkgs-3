From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: {standard, lib, doc}: What the hell is happening with `priority` properties
Date: Tue, 24 Sep 2019 23:49:22 +0000
Message-ID: <69377.c534791152@nixpkgs.nixlore.dev>
In-Reply-To: <69377@nixpkgs.nixlore.dev>
References: <69377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69377#issuecomment-534791152
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The continuation would be:

Separate priority defaults for `option`s, that are for some reason not higher, but lower then the all other defaults. And `mkVMOverride` that is higher priority then `mkForce`, but still not high enough then `nix-env` default or the negative priority values. 

https://github.com/NixOS/nixpkgs/blob/6d2e24e80e8a0cc5318bc93d5c6b565008aea245/lib/modules.nix#L518-L521

Since all these are different values - they obviously overlap somewhere in sets.

And since there is not much explanation.
I imagine and seems - things are going like this: `nix-env` introduced the `0`, and for possibility to some override through `nix-env` - it is kept as such, and all other priories are lower. Then `buildEnv` was introduced, with `5` (remember - possibility `nix-env` override). Then for the reason for `build-vm`, probably a build server, others (mostly used in QEMU), goes in `mkVMOverride` `10`, that is probably also why `mkForce` lower, so VM overrides would work. I remember such discussion years ago.

Why `mkOptionDefault` is smaller priority then normal defaults or `mkDefault`?
Probably https://github.com/NixOS/nixpkgs/commit/0e333688cea468a28516bf6935648c03ed62a7bb
by deductive reasoning deriving that `mkOptionDefault` played the role in the laziness of undeclared options - the main usage is in the `modules` also:
https://github.com/NixOS/nixpkgs/blob/6d2e24e80e8a0cc5318bc93d5c6b565008aea245/lib/modules.nix#L310-L317
It was `1001` at first but was lowered to `1500` by https://github.com/NixOS/nixpkgs/pull/42138 to squeeze in hardware overrides between `mkDefault` and `mkOptionDefault`.

So - `mkOptionDefault` `1500` is sort of - the rock bottom - for default values in `options`. When person sets value - it becomes ... well wait - we will see... `mkOptionDefault` is used automatically (everywhere implicitly) and explicitly almost nowhere explicitly - & because of the name users&contributors can confuse it with the `default` priority for all `option` values, as I just confused before drilling hard.

Also person that lowered `mkOptionDefault` the meaning of the other option/priority - `mkDefault`. `mkDefault` also is not the admin domain, it is used to set default distro `env` values.

The admin-set `option`, as everything written by admin without `override`s in configuration, becomes `defaultPriority` - `100`.
This is first introduction of `defaultPriority`
https://github.com/NixOS/nixpkgs/blob/b81b3ad1b052aeb2edcf493167df7348b7bfb293/lib/modules.nix#L430-L454
From that time - everything user sets moved from priority `5` to `100`.

The good news is - the system, despite our efforts, still holds water. What we need to do - is to document things better - at first.
