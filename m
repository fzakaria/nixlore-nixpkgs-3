From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leksah: add the appropriate deps (don't merge)
Date: Mon, 07 Dec 2015 15:25:53 +0000
Message-ID: <10351.c162556829@nixpkgs.nixlore.dev>
In-Reply-To: <10351@nixpkgs.nixlore.dev>
References: <10351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10351#issuecomment-162556829
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased over the latest `nixos-unstable` and removed the `wrapGAppsHook` hack.

I'm now getting a build error that I do not understand. The log looks like this:

```
strip:/nix/store/1dlzaccxnfnxgxlcm89yhl03qm2zghvi-leksah-0.15.1.4/lib/ghc-7.10.2/leksah-0.15.1.4/IDE/Command.dyn_hi: File format not recognized
strip:/nix/store/1dlzaccxnfnxgxlcm89yhl03qm2zghvi-leksah-0.15.1.4/lib/ghc-7.10.2/leksah-0.15.1.4/IDE/Command.hi: File format not recognized
strip:/nix/store/1dlzaccxnfnxgxlcm89yhl03qm2zghvi-leksah-0.15.1.4/bin/leksah: File format not recognized
strip:/nix/store/1dlzaccxnfnxgxlcm89yhl03qm2zghvi-leksah-0.15.1.4/bin/bewleksah: File format not recognized
patching script interpreter paths in /nix/store/1dlzaccxnfnxgxlcm89yhl03qm2zghvi-leksah-0.15.1.4
builder for ‘/nix/store/wi95akhnjz5qxrq2vmizysdzxw0rjid2-leksah-0.15.1.4.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/4kv5rv3smqimgzbzigmmmsqdzdfwkqcc-ghc-7.10.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/4kv5rv3smqimgzbzigmmmsqdzdfwkqcc-ghc-7.10.2.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

Since `strip` failures aren't supposed to be fatal, I'm not sure what the problem is.

The good news: invoking `/nix/store/***-leksah-0.15.1.4/bin/leksah` seems to launch fine. (Oddly it didn't seem to be cleaned out of my `/nix/store` immediately after the failure).

Maybe others want to give it a try..
