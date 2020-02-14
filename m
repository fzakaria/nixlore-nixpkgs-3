From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_SSHOPTS not passed properly to nix-build in nixos-rebuild.sh
Date: Fri, 14 Feb 2020 23:08:53 +0000
Message-ID: <80142.c586513550@nixpkgs.nixlore.dev>
In-Reply-To: <80142@nixpkgs.nixlore.dev>
References: <80142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80142#issuecomment-586513550
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reading through https://github.com/NixOS/nix/issues/1994 it seems NIX_SSHOPTS isn't supported for `ssh://` paths.
The best thing you could do would to create custom ssh_config and pass as a parameter, described in https://github.com/NixOS/nix/issues/1994#issuecomment-392195357
