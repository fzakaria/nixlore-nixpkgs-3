From: "sopvop" <sopvop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Fri, 07 Jul 2017 07:58:32 +0000
Message-ID: <27196.c313614618@nixpkgs.nixlore.dev>
In-Reply-To: <27196@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#issuecomment-313614618
X-GitHub-Login: sopvop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be beneficial to also split `--dynlibdir` and `--libdir` described [here](https://cabal.readthedocs.io/en/latest/installing-packages.html#cmdoption-setup-configure-dynlibdir), so you can have `dev` output with static libs and interface files, and `out` with runtime dynamically linked libraries.

I think it only works with ghc 8.0+, so it should be conditionally enabled.
