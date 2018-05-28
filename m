From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking frameworks on macOS fails in sandboxed mode
Date: Mon, 28 May 2018 18:55:18 +0000
Message-ID: <41099.c392586725@nixpkgs.nixlore.dev>
In-Reply-To: <41099@nixpkgs.nixlore.dev>
References: <41099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41099#issuecomment-392586725
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 But how can it be that dmd 2.079.0 is building on hydra currently but 2.079.1 is not?
If you look at the failed build at https://hydra.nixos.org/build/74738686 you see the error `posix.mak:134: *** open: /tmp/TZDatabaseDirFile: Permission denied.  Stop.` in the log.
The TZDatabaseDirFile is used in 2.079.0 exactly the same.

2.079.0: https://github.com/dlang/phobos/blob/v2.079.0/posix.mak#L134
2.079.1: https://github.com/dlang/phobos/blob/v2.079.1/posix.mak#L134

As can be seen, there were no changes at all to the Makefile and the derivation didn't change anything with that too.
So how is it possible that this Permission denied error is coming up with 2.079.1?
Are the hydra machines use different versions of nix or are they differently configured?
GrahamBorgOfC machines have also totally different behavior/errors when building dmd 2.079.1 (But it's also a permission denied error). See e.g.: https://github.com/NixOS/nixpkgs/pull/41008#issuecomment-391613907
