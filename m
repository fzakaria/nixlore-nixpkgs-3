From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: 1.1 -> 1.3
Date: Tue, 04 Feb 2020 12:01:47 +0000
Message-ID: <79174.c581875667@nixpkgs.nixlore.dev>
In-Reply-To: <79174@nixpkgs.nixlore.dev>
References: <79174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79174#issuecomment-581875667
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, your file misses the Darwin-only arguments, as revealed by ofBorg failure.

To test that your checkout where you prepare the PR has a usable Julia 1.3 package, do `nix-build -o julia-1.3 /path/to/nixpkgs-checkout -A julia_1_3` to get a `julia-1.3` symlink to the built package.

In general, I guess the Nix manual could be useful (note that Nix, Nixpkgs and NixOS have their own different manuals)
