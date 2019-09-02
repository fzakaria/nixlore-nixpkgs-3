From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Fix #65564
Date: Mon, 02 Sep 2019 23:18:39 +0000
Message-ID: <67968.c527256292@nixpkgs.nixlore.dev>
In-Reply-To: <67968@nixpkgs.nixlore.dev>
References: <67968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67968#issuecomment-527256292
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 nice, thanks a lot for this!

I gave this a test run, and could get the virtualbox tests to work. However, some assertion inside `pkgs/os-specific/linux/phc-intel/default.nix` seemed to prevent running the tests:

```
assertion failed at /home/flokli/dev/nixos/nixpkgs-virtualbox-fix/pkgs/os-specific/linux/phc-intel/default.nix:4:1
```

I was lazy, commented-out the assertion, and the tests did pass :tada: 

I'm not sure why this resurfaced now.
Did you run into it as well?

What about that line here in `nixos/tests/virtualbox`?

```
    # XXX: Remove this once TSS location detection has been fixed in VirtualBox
    boot.kernelPackages = pkgs.linuxPackages_4_9;
```

is this fixed by now? Can we move to a more recent kernel?
