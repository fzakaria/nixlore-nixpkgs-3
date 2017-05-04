From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update terragrunt to latest release 0.12.5
Date: Thu, 04 May 2017 03:15:25 +0000
Message-ID: <25472.c299088389@nixpkgs.nixlore.dev>
In-Reply-To: <25472@nixpkgs.nixlore.dev>
References: <25472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25472#issuecomment-299088389
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@loupgaroublond 

1) instead of carrying 2 files that are almost identical, you can also use a function but it's probably not worth it in this case, as we will be dropping the old version sometime over the next few months. For inspiration you can see how it's done with [terraform](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/terraform/default.nix) or [vala](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/vala/default.nix).

2) are we sure that the dependencies haven't changed? 0.11 and 0.12 are both using the same ```deps.nix``` - they probably need separate files. I have a very crude script  [here](https://github.com/peterhoeg/nix-upgrade-scripts/blob/master/bin/nix-upgrade-go) that can help with updating dependencies.
