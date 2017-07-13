From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-packages: get rid of extra build depedencies for manpages
Date: Thu, 13 Jul 2017 09:41:55 +0000
Message-ID: <26818.c315028004@nixpkgs.nixlore.dev>
In-Reply-To: <26818@nixpkgs.nixlore.dev>
References: <26818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26818#issuecomment-315028004
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right.  I thought of `meta.outputsToInstall` and such, but I don't see it checked against `.outputs` on any relevant places (only attribute existence is checked), and `nix-env` checks the real outputs of the derivation (like Hydra) so there's no help anyway.
