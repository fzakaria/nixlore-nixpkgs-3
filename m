From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: `steamlink`
Date: Mon, 17 May 2021 14:24:53 +0000
Message-ID: <77026.c842368921@nixpkgs.nixlore.dev>
In-Reply-To: <77026@nixpkgs.nixlore.dev>
References: <77026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77026#issuecomment-842368921
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ChrisOboe I'm happy to help you debug, but this might not be the proper forum for that, would be happy to help in my NUR repo/[the PR](https://github.com/drewrisinger/nur-packages/pull/78). I'm not using the x86_64-linux steamlink myself currently, but just off the top of my head, a few tools to help you figure out why these ``qtbase-5.14.2-dev`` are both being included are:
* ``nix why-depends``: https://nixos.wiki/wiki/Nix_command/why-depends
* ``nix-tree``: https://github.com/utdemir/nix-tree

At a quick glance, I'd guess that somehow one of my overrides or overlays isn't working properly, or mixing the overridden version w/ the non-overridden version.
