From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Complete build on "wide" public cloud?
Date: Wed, 18 Oct 2017 09:48:26 +0000
Message-ID: <30525.c337529961@nixpkgs.nixlore.dev>
In-Reply-To: <30525@nixpkgs.nixlore.dev>
References: <30525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30525#issuecomment-337529961
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with 1-second billing, it's still advantageous to reuse instances to prevent having to download the same dependencies over and over again. Hydra doesn't currently schedule builds in a way to minimize downloads, but there will be a lot of overlap between dependencies anyway (e.g. stdenv will be the same for most builds).

`hydra.nixos.org` uses a script called `hydra-provisioner` that creates EC2 spot instances depending on the current queue size. `hydra-provisioner` uses NixOps, but any provisioning method will do; the only requirement is that the machines are reachable via SSH and have Nix installed (doesn't even have to be NixOS). The use of NixOps is not ideal for 1-second billing because the deployment can take a few minutes. It would be better to pre-bake an AMI with the required configuration and to use spot fleet to spin up instances.
