From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations and rollback to any configuration
Date: Sat, 22 Oct 2022 05:52:56 +0000
Message-ID: <24374.c1287640020@nixpkgs.nixlore.dev>
In-Reply-To: <24374@nixpkgs.nixlore.dev>
References: <24374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24374#issuecomment-1287640020
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it would be great if `nixos-rebuild boot` could be set to an old derivation. For some reasons I can't always choose that I startup (not sure why the raspberry pi does not always recognize the keyboard) and it would be great to have.

Use this to boot to a previous generation. Replace 28 with your generation.

    nix-env --switch-generation 28 -p /nix/var/nix/profiles/system
