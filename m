From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.azureImage does not exist
Date: Mon, 10 Aug 2020 04:18:31 +0000
Message-ID: <86005.c671154928@nixpkgs.nixlore.dev>
In-Reply-To: <86005@nixpkgs.nixlore.dev>
References: <86005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86005#issuecomment-671154928
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #86113  definitely fixed this issue for me, thanks.
For more context someone else finding this issue, I messed things up by changing the `pkgs` import to `import <nixpkgs> {}` in [`image.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/maintainers/scripts/azure-new/examples/basic/image.nix) but my current channel (20.03) didn't have the `virtualisation.azureImage` attribute yet.
