From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Port NixOs tests to python
Date: Sun, 15 Dec 2019 15:41:19 +0000
Message-ID: <75695.rc357986988@nixpkgs.nixlore.dev>
In-Reply-To: <75695.patch.23d164edb499@nixpkgs.nixlore.dev>
References: <75695@nixpkgs.nixlore.dev> <75695.patch.23d164edb499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75695#discussion_r357986988
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wireguard/namespaces.nix b/nixos/tests/wireguard/namespaces.nix
> @@ -65,16 +65,16 @@ import ../make-test.nix ({ pkgs, ...} : {
> [...]
> -    $peer0->waitForUnit("wireguard-wg0.service");
> -    $peer1->waitForUnit("wireguard-wg0.service");
> -    $peer2->waitForUnit("wireguard-wg0.service");
> -    $peer3->waitForUnit("wireguard-wg0.service");
> +    peer0.wait_for_unit("wireguard-wg0.service")
> +    peer1.wait_for_unit("wireguard-wg0.service")
> +    peer2.wait_for_unit("wireguard-wg0.service")
> +    peer3.wait_for_unit("wireguard-wg0.service")

how about 

```python
for machine in peer0, peer1, peer2, peer3:
  machine.wait_for_unit("wireguard-wg0.service")
```
