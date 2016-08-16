From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: cleanups & improvements to run on non-NixOS systems
Date: Tue, 16 Aug 2016 03:11:27 +0000
Message-ID: <17768.c239990318@nixpkgs.nixlore.dev>
In-Reply-To: <17768@nixpkgs.nixlore.dev>
References: <17768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17768#issuecomment-239990318
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But why wouldn't nix be able to build a system closure with a configuration.nix on the Ubuntu machine?

It would, just not inside the chroot. You don't need `nix-copy-closure`.

Run `nix-build '<nixpkgs/nixos>' -A system` then `sudo nixos-install --closure /nix/store/…` on the output of that…
