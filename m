From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zram-generator: use nix-update-script, update Cargo.lock
Date: Sat, 19 Dec 2026 22:30:20 +0000
Message-ID: <604827.rc4990257792@nixpkgs.nixlore.dev>
In-Reply-To: <604827.patch.16c55d68f41f@nixpkgs.nixlore.dev>
References: <604827@nixpkgs.nixlore.dev> <604827.patch.16c55d68f41f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604827#discussion_r4990257792
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219223020.cHascQYrlWB0C1VIA8G5_QgjnhCP_F6Qmn_lKRg2MVM@z>

> diff --git a/pkgs/by-name/zr/zram-generator/package.nix b/pkgs/by-name/zr/zram-generator/package.nix

Its been a second since i worked with missing cargo lock files, but is this `cp` actually necessary? It might be due to `make` build script shenanigans. If it is necessary, shouldn't it be `finalAttrs.cargoLock.lockFile` to make `overrideAttrs` less painful?
