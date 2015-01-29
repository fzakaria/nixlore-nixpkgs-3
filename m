From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] default applications for xserver specified by mime types
Date: Thu, 29 Jan 2015 15:22:59 +0000
Message-ID: <5966.c72042421@nixpkgs.nixlore.dev>
In-Reply-To: <5966@nixpkgs.nixlore.dev>
References: <5966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5966#issuecomment-72042421
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks nice, although I'm not sure if having it under services is the best places, as it looks mostly a user-specific thing. Maybe we could factor the core out into something like `pkgs.mkDefaultApps` which could then be just added to `systemPackages` or installed via nix-env or activated by the option you suggest.

But I guess we can do such improvements later, even move this into another place if we find a better one.
