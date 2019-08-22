From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: adding jormungandr service
Date: Thu, 22 Aug 2019 05:06:33 +0000
Message-ID: <67213.rc316497715@nixpkgs.nixlore.dev>
In-Reply-To: <67213.rc316465856@nixpkgs.nixlore.dev>
References: <67213@nixpkgs.nixlore.dev> <67213.rc316465856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67213#discussion_r316497715
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/jormungandr.nix b/nixos/tests/jormungandr.nix
> @@ -0,0 +1,49 @@
> [...]
> +    # After that, we generate our public key from it
> +    $bft->succeed("cat /root/key.prv | jcli key to-public > /root/key.pub");
> +
> +    # We add our public key as a consensus leader in the genesis configration file
> +    $bft->succeed("sed -ie \"s/ed25519_pk1vvwp2s0n5jl5f4xcjurp2e92sj2awehkrydrlas4vgqr7xzt33jsadha32/\$(cat /root/key.pub)/\" /root/genesis.yaml");
> +
> +    # Now we can generate the genesis block from it
> +    $bft->succeed("jcli genesis encode --input /root/genesis.yaml --output /var/lib/jormungandr/block-0.bin");

No, this is just for the test, in real life, you would generate the block privately or use one provided by 3rd party.
