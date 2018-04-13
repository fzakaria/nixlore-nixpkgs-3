From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: add /nix/store with correct permissions
Date: Fri, 13 Apr 2018 08:48:59 +0000
Message-ID: <38837.c381069188@nixpkgs.nixlore.dev>
In-Reply-To: <38837@nixpkgs.nixlore.dev>
References: <38837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38837#issuecomment-381069188
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest patch I'm checking that there is more than one item in $layerClosure. There is always one item which is the layer definition. More if there is some `/nix/store` paths to be added.

`nix/store` path is added to `$layerFiles` so that the code checks later that `nix/store` is not already present in a parent layer.
