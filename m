From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: Patch config.nix.in to reference host platform binaries
Date: Mon, 02 Mar 2020 23:25:21 +0000
Message-ID: <81317.c593675595@nixpkgs.nixlore.dev>
In-Reply-To: <81317@nixpkgs.nixlore.dev>
References: <81317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81317#issuecomment-593675595
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built this, and `nix-store -qR $(nix-build -A pkgsCross.armv7l-hf-multiplatform.nix)` seems to have references to native `coreutils`, `glibc` and whatnot, however, it seems to be an improvement.

Did you copy over the closure and see if nix behaves properly?
