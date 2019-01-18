From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terraform-providers: new providers + version bumps
Date: Fri, 18 Jan 2019 17:32:28 +0000
Message-ID: <52937.r194204710@nixpkgs.nixlore.dev>
In-Reply-To: <52937@nixpkgs.nixlore.dev>
References: <52937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52937#pullrequestreview-194204710
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

google and google-beta are colliding when building the full version of terraform:
```
$ nix-build nixpkgs/ -A terraform.full
these derivations will be built:
  /nix/store/yz2psm8bpcrq6nw7z5my2x903ih81km1-tf-plugin-env.drv
  /nix/store/hv2429i5746vwqla08fh0sh3swsdzfk5-terraform-0.11.11.drv
building '/nix/store/yz2psm8bpcrq6nw7z5my2x903ih81km1-tf-plugin-env.drv'...
collision between `/nix/store/z673jw5bflk84chhd90iiys6w8d7pl39-terraform-provider-google-beta-1.20.0-bin/bin/scripts' and `/nix/store/g6f2qc9pp7cqk5q53sl5by4hs83dlmzn-terraform-provider-google-1.20.0-bin/bin/scripts'
builder for '/nix/store/yz2psm8bpcrq6nw7z5my2x903ih81km1-tf-plugin-env.drv' failed with exit code 25
cannot build derivation '/nix/store/hv2429i5746vwqla08fh0sh3swsdzfk5-terraform-0.11.11.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hv2429i5746vwqla08fh0sh3swsdzfk5-terraform-0.11.11.drv' failed
```
