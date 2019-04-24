From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add generatePrivateKeyFile option + test
Date: Wed, 24 Apr 2019 11:44:24 +0000
Message-ID: <60138.rc278082789@nixpkgs.nixlore.dev>
In-Reply-To: <60138.rc278062332@nixpkgs.nixlore.dev>
References: <60138@nixpkgs.nixlore.dev> <60138.rc278062332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60138#discussion_r278082789
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wireguard/generated.nix b/nixos/tests/wireguard/generated.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +    my ($retcode, $peer2pubkey) = $peer2->execute("wg pubkey < /etc/wireguard/private");
> +    $peer2pubkey =~ s/\s+$//;
> +    if ($retcode != 0) {
> +      die "Could not read public key from peer2";
> +    }
> +
> +    $peer1->succeed("wg set wg0 peer $peer2pubkey allowed-ips 10.10.10.2/32 endpoint 192.168.1.2:12345 persistent-keepalive 1");

Left As An Exercise To The Reader.

Frankly I don't know :/,  beyond some (probably somewhat manual) "intake" process during provisioning. It may be that this isn't an option most people would choose to use with Nixops (though I will).
