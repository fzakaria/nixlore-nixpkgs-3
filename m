From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.org-roam: init at 0.1.2
Date: Mon, 08 Jun 2020 11:02:33 +0000
Message-ID: <80280.c640533574@nixpkgs.nixlore.dev>
In-Reply-To: <80280@nixpkgs.nixlore.dev>
References: <80280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80280#issuecomment-640533574
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JeffreyBenjaminBrown

`{ pkgs ? import <nixpkgs> {} }: {}` is syntax for "create a function that takes an attrset where `pkgs` _defaults_   to `import <nixpkgs> {}`".

The thing is you are _explicitly passing_ `pkgs` here https://github.com/JeffreyBenjaminBrown/nixos-experiments/blob/master/packages.nix#L5 which makes the entire overlay addition moot.

What you should be doing is adding the overlay to the NixOS option `nixpkgs.overlay` as shown in the overlay README: https://github.com/nix-community/emacs-overlay#latest-master-each-rebuild.
