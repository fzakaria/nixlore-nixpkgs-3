From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simutrans: update, refactor, improve, add paksets
Date: Sat, 28 Mar 2015 15:11:26 +0000
Message-ID: <7019.c87244784@nixpkgs.nixlore.dev>
In-Reply-To: <7019@nixpkgs.nixlore.dev>
References: <7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7019#issuecomment-87244784
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer, something like the following should work (adapt as needed)
1. Checkout vcunat's branch
2. `nix-build /path/to/nixpkgs/ -A simutrans`
This produces a symlink `results` pointing to the build output. Alternatively, you can `nix-env -iA pkgs.simutrans -f /path/to/nixpkgs` to install simutrans into your user's environment.
