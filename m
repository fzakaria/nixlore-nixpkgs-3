From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Remove pkgs aliases
Date: Sat, 02 Apr 2016 17:06:33 +0000
Message-ID: <14398.c204758548@nixpkgs.nixlore.dev>
In-Reply-To: <14398@nixpkgs.nixlore.dev>
References: <14398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14398#issuecomment-204758548
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my nixpkgs config I make heavy use of `packageOverrides`, using `override` and `overrideDerivation`, as well as redefining some aliases, e.g. I set `openssl = pkgs.libressl_2_3`. Does this PR change the best way to set aliases with custom overrides? Is there a way I can run the static analysis myself?

`packageOverrides` doesn't seem to make a `self` available in scope, but `pkgs.overridePackages` does. Should I switch which function I'm using?

Current docs: https://nixos.org/nixpkgs/manual/#sec-modify-via-packageOverrides
