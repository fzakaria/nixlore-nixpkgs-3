From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails
Date: Tue, 26 Jan 2016 21:34:46 +0000
Message-ID: <12629.c175241662@nixpkgs.nixlore.dev>
In-Reply-To: <12629@nixpkgs.nixlore.dev>
References: <12629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12629#issuecomment-175241662
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.
1. Evaluating `curl -L https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.nix.x86_64-linux/latest-finished/nix/pkg/nix-1.10-x86_64-linux.nixpkg \
   | nix-install-package --non-interactive -` installed nix-1.10 into root environment, but `nixos-rebuild` doesn't use nix from environment, it uses hardcoded `nix-1.9`.
2. It halts during building newer nix, but shouldn't. I think, this is a backward-incompatible regression
3. As for `_NIXOS_REBUILD_REEXEC`, I do not quite understand what does it do (has no manual)
