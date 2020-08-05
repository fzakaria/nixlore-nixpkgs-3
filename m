From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage creates skewed sized layers
Date: Wed, 05 Aug 2020 00:51:19 +0000
Message-ID: <48462.c668906116@nixpkgs.nixlore.dev>
In-Reply-To: <48462@nixpkgs.nixlore.dev>
References: <48462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-668906116
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fare : proof of concept https://github.com/tomberek/nixpkgs/blob/tom/docker_hints/pkgs/build-support/docker/default.nix#L299 that i've successfully used in the past to give me control over the grouping of the layers. I called it "hints" and normally would do sets of 20 packages. I found it helpful to also give very large packages their own layer to help even out the sizes (improving parallel download, processing speed).

This is probably bit rot now that dockerTools has been updated, but the concept may survive.

For discussion:
- `layerGrouping = [ 10 10 10 10 ];` Make up to 4 layers with 10 packages each, then individuals packages.
- `layerGroupMaxMb = 1024;` Group layers together unless it would exceed 1Gb.

If both options are given, both would apply? So you can end up with something like:
```
[ 8 2     10     10     3 1 6     1 1 1 1 1 1 1 1 1 1 1 1 1 1]
```
If the first grew to be above 1G and last set of 10 had a single package that was almost 1G.

Edit:
- `layerGroupMinMb = 1;` Group together individual layers if they are super small. This is helpful during portions of a closure involving lots of small text/config files.
```
[ 8 2     10     10     3 1 6     1 3 3 1 1 1 1]
```
None of this would change the order.
