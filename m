From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.flannel: port to python, unbreak
Date: Wed, 15 Apr 2020 12:05:36 +0000
Message-ID: <85252.rc408790528@nixpkgs.nixlore.dev>
In-Reply-To: <85252.rc408788687@nixpkgs.nixlore.dev>
References: <85252@nixpkgs.nixlore.dev> <85252.rc408788687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85252#discussion_r408790528
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/flannel.nix b/nixos/tests/flannel.nix
> @@ -32,25 +36,22 @@ import ./make-test.nix ({ pkgs, ...} : {
> [...]
> +    node2.wait_for_unit("flannel.service")
> 
> -    my $ip1 = $node1->succeed("ip -4 addr show flannel.1 | grep -oP '(?<=inet).*(?=/)'");
> -    my $ip2 = $node2->succeed("ip -4 addr show flannel.1 | grep -oP '(?<=inet).*(?=/)'");
> +    node1.wait_until_succeeds("ip l show dev flannel0")
> +    ip1 = node1.succeed("ip -4 addr show flannel0 | grep -oP '(?<=inet).*(?=/)'")
> +    node2.wait_until_succeeds("ip l show dev flannel0")
> +    ip2 = node2.succeed("ip -4 addr show flannel0 | grep -oP '(?<=inet).*(?=/)'")

The code is the same as before - I just added a step to wait for the interface to show up, as it sometimes wasn't there yet. We need to look up the other machines's IP address to do the pinging.
