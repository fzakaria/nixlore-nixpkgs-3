From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker & docker-machine-xhyve: enable darwin support
Date: Mon, 20 Nov 2017 14:26:12 +0000
Message-ID: <31737.c345710680@nixpkgs.nixlore.dev>
In-Reply-To: <31737@nixpkgs.nixlore.dev>
References: <31737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31737#issuecomment-345710680
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hopefully that fixed the evaluation. I tested successfully with `nix-instantiate -A docker --argstr system 'x86_64-linux' --show-trace` on darwin. However, the errors i got were related with the `installPhase` and not with meta as the borg suggested. It would be nice if the borg used `--show-trace` by default.

```Shell
error: while evaluating the attribute ‘installPhase’ of the derivation ‘docker-17.09.0-ce’ at /PATH/TO/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:98:11:
while evaluating ‘optionalString’ at /PATH/TO/nixpkgs/lib/strings.nix:138:26, called from //PATH/TOnixpkgs/pkgs/applications/virtualization/docker/default.nix:128:20:
undefined variable ‘docker-containerd’ at /PATH/TO/nixpkgs/pkgs/applications/virtualization/docker/default.nix:139:15
```
