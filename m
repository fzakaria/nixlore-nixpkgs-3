From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Mon, 29 Jan 2018 13:56:23 +0000
Message-ID: <33700.c361252378@nixpkgs.nixlore.dev>
In-Reply-To: <33700@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#issuecomment-361252378
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to determine whether options were being set. The module system would have to preserve the priority for that to work, which it doesn't expose. That is, it's not in the output of `nix-instantiate --strict --show-trace --eval -E '(import ./nixos { configuration = { }; }).options.nixpkgs.config'`. `isDefined` isn't useful because it is set to `true` when a default value is present.
