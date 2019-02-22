From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fltrdr: init at 0.1.0
Date: Fri, 22 Feb 2019 18:09:00 +0000
Message-ID: <56048.c466491091@nixpkgs.nixlore.dev>
In-Reply-To: <56048@nixpkgs.nixlore.dev>
References: <56048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56048#issuecomment-466491091
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dtzWill/nixpkgs/blob/1a32862ba887ebf31f6a95d812d923b9e36f1942/pkgs/tools/misc/fltrdr/default.nix <--- what I ended up with, seems to work for me! :)

In `pkgs/top-level/all-packages.nix`, the `callPackages` for `fltrdr` (since it needs to have something supporting C++17) should specify `stdenv = gcc8Stdenv;`.

This includes the version bump, FWIW, hope it helps!
