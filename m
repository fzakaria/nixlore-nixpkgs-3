From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: add generatePrivateKeyFile option + test
Date: Wed, 24 Apr 2019 10:40:24 +0000
Message-ID: <60138.rc278062332@nixpkgs.nixlore.dev>
In-Reply-To: <60138.patch.f57fc6c881ff@nixpkgs.nixlore.dev>
References: <60138@nixpkgs.nixlore.dev> <60138.patch.f57fc6c881ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60138#discussion_r278062332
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

I'm probably missing something, but how would you exchange pubkeys e.g. when deploying two wireguard peers in a nixops network?
