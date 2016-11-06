From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot compile haskellPackages.reflex
Date: Sun, 06 Nov 2016 19:22:55 +0000
Message-ID: <20200.c258703597@nixpkgs.nixlore.dev>
In-Reply-To: <20200@nixpkgs.nixlore.dev>
References: <20200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20200#issuecomment-258703597
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. The Haskell package set is generated pretty much automatically, so the fact that a package fails to build in itself is not necessarily a Nixpkgs issue, but may simply reflect a broken upstream. In those cases it's probably more effective to report the problem upstream.

Here it seems like the resolver fails due to package bounds, so you may be able to fix the builds by jailbreaking. See e.g., https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-common.nix#L1046
