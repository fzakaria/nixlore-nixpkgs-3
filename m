From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Thu, 21 May 2020 11:53:27 +0000
Message-ID: <87383.c632045056@nixpkgs.nixlore.dev>
In-Reply-To: <87383@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#issuecomment-632045056
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The build error](https://gist.github.com/GrahamcOfBorg/c7b0ee7f3ad134799742c15990e818a2) says:

> modSha256 is deprecated and will be removed in the next release (20.09), use vendorSha256 instead

I tried building locally just using `vendorSha256` instead of `modSha256` but that gave the error:

> error: anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/development/go-modules/generic/default.nix:3:1 called without required argument 'modSha256', at /home/stian/devp/nixpkgs/pkgs/applications/misc/dstask/default.nix:3:1

Does that mean that `buildGoModule` itself need to be changed for the build to pass?
