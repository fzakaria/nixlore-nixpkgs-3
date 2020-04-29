From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman packaging impurities
Date: Wed, 29 Apr 2020 23:29:21 +0000
Message-ID: <86245.c621522551@nixpkgs.nixlore.dev>
In-Reply-To: <86245@nixpkgs.nixlore.dev>
References: <86245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86245#issuecomment-621522551
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this expected to work without registry and policy files in /etc/containers?

This already works with rootless podman if you have the appropriate subuib/subgids set up.
If https://github.com/NixOS/nixpkgs/pull/86278 is merged `nix-shell -p podman --run "podman ..."` will work out of the box on NixOS.
