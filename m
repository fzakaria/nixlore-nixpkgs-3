From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "riak-cs: add to nixpkgs"
Date: Mon, 21 Nov 2016 10:41:13 +0000
Message-ID: <20595.c261902783@nixpkgs.nixlore.dev>
In-Reply-To: <20595@nixpkgs.nixlore.dev>
References: <20595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20595#issuecomment-261902783
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@falsifian got it! Seems like it's a problem with adding a default package to the service module. https://github.com/NixOS/nixpkgs/blob/98a9d815e05dd56aba0f9040d96092335cd90444/nixos/modules/services/databases/riak.nix#L21-L27 <- if you look at this, there's a reason riak avoids a default option: when generating the manual, the system attempts to reference derivations of packages that have already been built. On an i686 machine, this is impossible to perform; therefore, the i686 system fails.

I'll delete the `default` option within the package to make it congruent with the riak package.

cc @LnL7
