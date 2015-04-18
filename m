From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails with "xsltproc: cannot execute binary file: Exec format error" after last upgrade
Date: Sat, 18 Apr 2015 10:33:14 +0000
Message-ID: <7339.c94152706@nixpkgs.nixlore.dev>
In-Reply-To: <7339@nixpkgs.nixlore.dev>
References: <7339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7339#issuecomment-94152706
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I have updated it (I have the same error without -j 1). Some precisions:

Yesterday I tried to run `nix-store --repair-path` on libxslt ; it seemed to solve that particular error but nixos-rebuild still failed with other similar errors ("cannot execute binary file"...). I tried to run --repair-path on the problematic paths until it told me "cannot repair path XXX"... I also tried `nix-store --verify --check-contents --repair` and `nix-store --delete $(nix-store --verify --check-contents)` (both aborted by me because way too slow) and `nixos-rebuild switch --repair` which failed with "cannot repair path XXX". Anyway `nix-store --verify --check-contents` found a lot of corrupted paths so I finally gave up and switched to the stable channel (which works fine).

Another precision: I'm a nixos newbie.
Thank you for the help :)
