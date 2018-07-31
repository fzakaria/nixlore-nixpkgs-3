From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Tue, 31 Jul 2018 23:53:09 +0000
Message-ID: <44276.c409404361@nixpkgs.nixlore.dev>
In-Reply-To: <44276@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#issuecomment-409404361
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda it could be possible that different versions of `graphite-web`, `carbon` and `whisper` can work together. However, since they share the same version, are published on the same date and [share the same release notes](https://graphite.readthedocs.io/en/latest/releases/1_1_3.html) I think upstream intends them to be used together. Having a shared `graphiteVersion` ensures this in `nixpkgs`. 

Note that we do [something similar with the Elasticsearch stack](https://github.com/NixOS/nixpkgs/blob/e8d6ceaf397959250b56fc5600144f9e25840b71/pkgs/top-level/all-packages.nix#L2263).

Having support for batch upgrades would also be nice of course. I guess batch upgrades can also ensure we upgrade all graphite packages together. What needs to be done to get the graphite packages to batch upgrade?
