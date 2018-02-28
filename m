From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing sqitch from master on macOS fails
Date: Wed, 28 Feb 2018 19:31:22 +0000
Message-ID: <36139.c369355439@nixpkgs.nixlore.dev>
In-Reply-To: <36139@nixpkgs.nixlore.dev>
References: <36139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36139#issuecomment-369355439
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would updating that line to `propagatedBuildInputs = stdenv.lib.optional stdenv.isLinux pkgs.utillinux.bin;` fix this? I am unable to test this because of another odd bug when running `nix-build -A perlPackages.AppSqitch` from a clone of this repo.
