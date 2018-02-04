From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standard gentoo-like "use" flags across nixpkgs
Date: Sun, 04 Feb 2018 16:07:59 +0000
Message-ID: <12877.c362918209@nixpkgs.nixlore.dev>
In-Reply-To: <12877@nixpkgs.nixlore.dev>
References: <12877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12877#issuecomment-362918209
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to test this would be to extend the current [`nixpkgs` NixOS module](../blob/master/nixos/modules/misc/nixpkgs.nix) to provide a verified `config` attribute set to `nixpkgs` (i.e., one constructed using the NixOS option machinery) instead of just the current anything goes `nixpkgs.config` option.

Ultimately you could imagine `nixpkgs` itself being changed to not default the `config` attribute to just importing  _~/.nixpkgs/config.nix_, but rather to use the NixOS module system to treat _~/.config/nixpkgs/config,nix_ as a module config  declaration for `nixpkgs.config` to be merged with the system declared one from _/etc/nixos/configuration.nix_ to generate the actual `config`  attribute in a verified manner.

Note also how this is nicely orthogonal to the use of overlaying and overriding which provide a nice modular way for the user to actually make changes to nixpkgs itself without having to fork it.
