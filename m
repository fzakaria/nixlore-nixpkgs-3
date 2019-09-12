From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Thu, 12 Sep 2019 18:20:46 +0000
Message-ID: <68265.c530945534@nixpkgs.nixlore.dev>
In-Reply-To: <68265@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#issuecomment-530945534
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To better answer your question, `<nixpkgs/nixos/release.nix>` is indeed used by Hydra. It is part of what ends up being used to add jobs the to hydra. See [the configuration](https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-configuration), which uses `release-combined.nix`, which in turn [imports `release.nix`](https://github.com/NixOS/nixpkgs/blob/2a10e8fef5f13a4b941fedd21e26f75dd291c108/nixos/release-combined.nix#L30-L34).

Though this in itself doesn't add it to the [tested jobset](https://github.com/NixOS/nixpkgs/blob/2a10e8fef5f13a4b941fedd21e26f75dd291c108/nixos/release-combined.nix#L41), which is what is used for channel advances.
