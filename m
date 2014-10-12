From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make nix-modules available when defining user environments.
Date: Sun, 12 Oct 2014 15:42:20 +0000
Message-ID: <4493.c58805473@nixpkgs.nixlore.dev>
In-Reply-To: <4493@nixpkgs.nixlore.dev>
References: <4493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4493#issuecomment-58805473
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman, what I want to have is a "nixuser" configuration file, similar to what "/etc/nixos/configuration.nix" is for NixOS.
I want to be able to pass a user specific configuration to a set of modules---which are provided like any nixos module---, evaluate the modules, and then, in all-packages.nix, configure the packages in nixpkgs.

In particular for vimProfiles, I start with a configuration for different vim profiles, that is a collection of vim plugins and customized key bindings, and then generate a package for each vim profile. The packages can then be installed independently.

It is also possible to declare and install the packages within the NixOS system configuration.
To collect all packages that are meaningful for the nixuser and the nixos configuration, I added "nixos/modules/nixuser-module-list.nix"

Does that help and make sense?
