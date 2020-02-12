From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS evaluation speed regression
Date: Wed, 12 Feb 2020 21:21:21 +0000
Message-ID: <79943.c585423507@nixpkgs.nixlore.dev>
In-Reply-To: <79943@nixpkgs.nixlore.dev>
References: <79943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79943#issuecomment-585423507
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flakes help with out-of-tree modules, but they're not necessary for modules that are in Nixpkgs but not in `module-list.nix`. Those can be imported using `imports = [ (pkgs.path + "/nixos/modules/.../bla.nix") ]`.
