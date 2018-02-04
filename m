From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standard gentoo-like "use" flags across nixpkgs
Date: Sun, 04 Feb 2018 15:45:18 +0000
Message-ID: <12877.c362916572@nixpkgs.nixlore.dev>
In-Reply-To: <12877@nixpkgs.nixlore.dev>
References: <12877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12877#issuecomment-362916572
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could technically add common flags to the top level `callPackage` namespace (see [_pkgs/top-level/splice.nix_](../blob/master/pkgs/top-level/splice.nix#L120)).  This way they would automatically become available to satisfy the arguments of all packages.

I think the real key, however, would be to take the [NixOS option declaration and checking machinery](https://nixos.org/nixos/manual/index.html#sec-writing-modules) and apply it to defining and declaring these options.  This way they would be documented, defaulted, checked, and ideally automatically extracted and made available on a website to lookup as with NixOS options.

Imagine if the top-level `config` attribute was not just sucked in blindly from _~/.config/nixpkgs/config.nix_, but rather generated from this file in the manner of the NixOS machine configuration.  That is, verified against a declaration of valid options, which itself is declared in a modular manner.

Packages could also have the option of extending the config with package specific options by providing an optional  `options` attribute (or perhaps `meta.options`?).  This would functions in the same manner as the [NixOS modules options attribute](https://nixos.org/nixos/manual/index.html#sec-option-declarations).  So, for example, a `config.emacs` entry _~/.config/nixpkgs/config.nix_ would be matched up and checked against an `emacs.options` declaration.
