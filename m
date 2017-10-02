From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install -I is broken
Date: Mon, 02 Oct 2017 08:05:58 +0000
Message-ID: <29986.c333466633@nixpkgs.nixlore.dev>
In-Reply-To: <29986@nixpkgs.nixlore.dev>
References: <29986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29986#issuecomment-333466633
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's because `nixos-install` doesn't pass it's arguments to underlying `nix-build`. Often, if you write a wrapper around `nix-build`, you don't expect users will see `nix-build` failures as your wrapper failures.

In this case it is not a bug, but feature request - pass `nixos-install` args to underlying `nix-build`

....

Ah, it's even worse then I thought

https://github.com/NixOS/nixpkgs/blob/e9f1d8693a666af293d690fabe561eea29c748a1/nixos/modules/installer/tools/nixos-install.sh#L31-L35
