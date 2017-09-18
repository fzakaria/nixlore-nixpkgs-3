From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Mon, 18 Sep 2017 23:29:12 +0000
Message-ID: <27340.c330384727@nixpkgs.nixlore.dev>
In-Reply-To: <27340@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#issuecomment-330384727
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp I think we should keep the commit.

There's an important distinction here:

If you use nixops, then as you describe in https://github.com/NixOS/nixpkgs/pull/27340#issuecomment-330079307, method (1) copies the value into your local nix store. But afterwards, the evaluation will fail, and nixops will not get a chance to copy the world-readable key into the nix store of the remote machine(s).

That is much better, because that way the key leakage is confined to your own machine (the one you run nixops on), where you can easily undo it by deleting the built store path, and does not get deployed into the world.

And, as @joachifm says, it will ensure that the the user knows that they messed up (even though they still have to manually remove the key from their store).
