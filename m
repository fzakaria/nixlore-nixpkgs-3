From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Renames stateVersion to stateEpoch
Date: Thu, 15 Nov 2018 11:50:17 +0000
Message-ID: <50112.c439014347@nixpkgs.nixlore.dev>
In-Reply-To: <50112@nixpkgs.nixlore.dev>
References: <50112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50112#issuecomment-439014347
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would make building the configuration impure

Ah right, good point.

Now what we'd need is a separate command `nixos-generate-state-versions` which fetches the target hosts `/var/lib/nixos/stateversion` and puts it into an `/etc/nixos/state-versions.nix` file. But hold on, we pretty much have something like this already, `nixos-generate-config` for `hardware-configuration.nix`!

So how about extending `nixos-generate-config` to output a state version configuration as well. Maybe even integrate it into `nixos-rebuild` somehow.
