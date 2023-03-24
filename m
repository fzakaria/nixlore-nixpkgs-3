From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_SSHOPTS not passed properly to nix-build in nixos-rebuild.sh
Date: Fri, 24 Mar 2023 06:47:51 +0000
Message-ID: <80142.c1482333103@nixpkgs.nixlore.dev>
In-Reply-To: <80142@nixpkgs.nixlore.dev>
References: <80142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80142#issuecomment-1482333103
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested.

```bash
NIX_SSHOPTS="-i ./terraform/testnet/id_rsa.pem"         
export NIX_SSHOPTS
nixos-rebuild switch --fast --flake .#node-test-a  --target-host root@ec2-3-250-164-158.eu-west-1.compute.amazonaws.com
```

It worked for me. Nix 22.11. Issue in theory may be closed, so may be where one could add docs about it?
