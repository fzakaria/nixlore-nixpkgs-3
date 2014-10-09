From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read only nix store coupled with NPM global installations
Date: Thu, 09 Oct 2014 14:17:11 +0000
Message-ID: <3393.c58515631@nixpkgs.nixlore.dev>
In-Reply-To: <3393@nixpkgs.nixlore.dev>
References: <3393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3393#issuecomment-58515631
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai actually npm2nix is quite compelling, it translates npm to nix packages that you install locally. So the end result is the same and as a bonus you get shared installs of the same packages, immutability, repeatability etc.

The current npm2nix has some problems but @svanderburg has a new version that works nicely, https://github.com/svanderburg/npm2nix/tree/reengineering . If you want to try that out you need to check out that branch and then `nix-env -f default.nix -iA build`.
