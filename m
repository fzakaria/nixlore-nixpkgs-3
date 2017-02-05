From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libnfc on macOS
Date: Sun, 05 Feb 2017 01:57:03 +0000
Message-ID: <22450.c277491833@nixpkgs.nixlore.dev>
In-Reply-To: <22450@nixpkgs.nixlore.dev>
References: <22450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22450#issuecomment-277491833
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my end, I've found that with `pkgconfig` added to the build environment, the readline error manifests (whereas it builds fine otherwise); adding both `pkgconfig` & `readline` allows it to build. There's no segfault, however.

As a side note, FWIW, `nix-shell --pure` is much weaker than the isolation provided by the build sandbox (it just clears most of the shell environment, you can still traverse the rootfs & pick up all sorts of impurities).
