From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS remote builder with cross compilation
Date: Wed, 19 Aug 2020 23:50:22 +0000
Message-ID: <60101.c676817647@nixpkgs.nixlore.dev>
In-Reply-To: <60101@nixpkgs.nixlore.dev>
References: <60101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60101#issuecomment-676817647
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for reference, I ended up moving to the Raspberry Pi 4 platform and using aarch64 as both the build and host architecture. I also needed to add `extra-platforms = aarch64-linux arm-linux` to /etc/nix/nix.conf. this meant that nix fetched prebuilt binaries from Hydra and I did not have to cross-compile anything.
