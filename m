From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: fixing generation of mathcomp extra packages
Date: Mon, 20 May 2019 13:08:44 +0000
Message-ID: <61747.c493980061@nixpkgs.nixlore.dev>
In-Reply-To: <61747@nixpkgs.nixlore.dev>
References: <61747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61747#issuecomment-493980061
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluation is still broken:

> nix-build -A coqPackages_8_5 --show-trace
error: while evaluating the attribute 'coqPackages_8_5' at …/nixpkgs/pkgs/top-level/coq-packages.nix:114:3:
while evaluating 'mkCoqPackages' at …/nixpkgs/pkgs/top-level/coq-packages.nix:88:19, called from …/nixpkgs/pkgs/top-level/coq-packages.nix:114:21:
while evaluating 'filterCoqPackages' at …/nixpkgs/pkgs/top-level/coq-packages.nix:65:28, called from …/nixpkgs/pkgs/top-level/coq-packages.nix:91:10:
while evaluating anonymous function at …/nixpkgs/pkgs/top-level/coq-packages.nix:67:22, called from …/nixpkgs/pkgs/top-level/coq-packages.nix:67:7:
while evaluating 'optional' at …/nixpkgs/lib/lists.nix:241:20, called from …/nixpkgs/pkgs/top-level/coq-packages.nix:70:9:
while evaluating the attribute 'mathcomp-analysis' at …/nixpkgs/pkgs/top-level/coq-packages.nix:46:78:
attribute 'mathcomp-analysis' missing, at …/nixpkgs/pkgs/top-level/coq-packages.nix:6:45
