From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config generates duplicate fileSystems entries and swapDevices
Date: Sat, 02 Mar 2024 07:13:17 +0000
Message-ID: <65773.c1974598212@nixpkgs.nixlore.dev>
In-Reply-To: <65773@nixpkgs.nixlore.dev>
References: <65773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65773#issuecomment-1974598212
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardware-configuration.nix you generate depends on how you mount the root partition. `nixos-generate-config` currently does not read the configuration in configuration.nix. Also, if you really know what you're doing and `nixos-generate-config` doesn't generate what you expected, you can certainly modify hardware-configuration.nix.
