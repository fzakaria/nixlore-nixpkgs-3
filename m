From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.multistate fails because of missing dependencies
Date: Thu, 03 Jan 2019 16:25:00 +0000
Message-ID: <53082.c451195608@nixpkgs.nixlore.dev>
In-Reply-To: <53082@nixpkgs.nixlore.dev>
References: <53082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53082#issuecomment-451195608
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around this for now with `nix-build -E 'with import <nixpkgs> {}; pkgs.haskell.lib.dontCheck (pkgs.haskellPackages.multistate)'`
