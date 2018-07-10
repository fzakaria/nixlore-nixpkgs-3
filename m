From: "gavinrogers" <gavinrogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] holochain-go: init at 0.1.0-alpha
Date: Tue, 10 Jul 2018 18:44:23 +0000
Message-ID: <42937.c403926437@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937#issuecomment-403926437
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm "Please use dep or another tool instead." in the README

Is there something in nixpkgs which might supply an example of this?

EDIT: Ok I built a deps.nix using dep-0.4.1 and dep2nix-0.0.1. There's not much difference really, and it breaks as ```glycerine/tmframe/testdata/logentry_gen.go``` uses ```glycerine/zebrapack/msgp``` which isn't in the Gopkg.lock which ```dep``` built (```github.com/tinylib/msgp``` is though). If I do refactor a little, I'd rather do that in a separate PR. Could this PR be merged as is?
