From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Tue, 19 Dec 2017 15:05:41 +0000
Message-ID: <32516.c352785162@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352785162
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine I thought you were just trying to build the node. You are correct that packaging the cardano-sl node for `nixpkgs` means we should not use the pinned `nixpkgs` from the cardano-sl repository.

`cardano-sl` is a Haskell project and you can see its Nix build instructions in `cardano-sl/pkgs/default.nix`. Then there's a script for running the node with some pre-defined configurations which is in this Nix file: `cardano-sl/scripts/launch/connect-to-cluster/default.nix`.

What you will want to do if you want to package the node for `nixpkgs` is get the Nix build instructions for the haskell project isolated. Then, the script can be isolated and added to the ecosystem (really, that mainnet script should be a systemd unit definition).

There is some work involved and I can show you a few examples. However, I do not think an import from derivation is the right thing to do here.
