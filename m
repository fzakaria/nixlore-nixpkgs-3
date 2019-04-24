From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add generatePrivateKeyFile option + test
Date: Wed, 24 Apr 2019 12:44:04 +0000
Message-ID: <60138.rc278104604@nixpkgs.nixlore.dev>
In-Reply-To: <60138.rc278062332@nixpkgs.nixlore.dev>
References: <60138@nixpkgs.nixlore.dev> <60138.rc278062332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60138#discussion_r278104604
X-GitHub-Login: Ma27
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

> Frankly I don't know :/, beyond some (probably somewhat manual) "intake" process during provisioning. It may be that this isn't an option most people would choose to use with Nixops (though I will).

Yeah this is more or less what I'm doing most of the time when using nixops to deploy stuff :)

> (I'm thinking I might integrate with Vault or something, but until then plan to just copy keys around by hand)

Some time ago I played around with Ansible+Vault and it actually felt quite nice to use (especially compared to how I do secret management with nixops at the moment). Unfortunately I'm not that experienced with this tooling, hence I don't consider myself sufficiently qualified to implement such a security-sensitive feature for a deployment tool.

But if you start implementing such a feature, feel free to ping me, I'd love to help out! :)
