From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing `nixos-rebuild switch` because of long networking.extraHosts
Date: Tue, 10 Feb 2015 10:27:45 +0000
Message-ID: <6276.c73677121@nixpkgs.nixlore.dev>
In-Reply-To: <6276@nixpkgs.nixlore.dev>
References: <6276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6276#issuecomment-73677121
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nix/issues/473.

But in this case we should be able to use `builtins.toFile`, given that hosts entries are unlikely to depend on derivations.
