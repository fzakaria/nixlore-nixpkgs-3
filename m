From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellngPackages.ghcWithPackages is removed by `nix-env -u`
Date: Mon, 02 Mar 2015 11:53:46 +0000
Message-ID: <6575.c76699509@nixpkgs.nixlore.dev>
In-Reply-To: <6575@nixpkgs.nixlore.dev>
References: <6575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6575#issuecomment-76699509
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only viable solutions to fix this issue appear to be:
1. remove the "-wrapper" suffix from the obsolete ghc wrapper,
2. attach the wrapper suffix to the `name` field, i.e. rename the wrapper to `ghc-wrapper-7.8.4`, or
3. add a suffix to the wrapper that's generated `ghcWithPackages`. 

I'm unsure what approach would be best.
