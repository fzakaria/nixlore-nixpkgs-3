From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add grsecurity module (RFC)
Date: Tue, 18 Mar 2014 15:46:48 +0000
Message-ID: <1875.c37948868@nixpkgs.nixlore.dev>
In-Reply-To: <1875@nixpkgs.nixlore.dev>
References: <1875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1875#issuecomment-37948868
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current status:
- `gradm` is now working-broken instead of broken-broken. Previously the default learning configuration would mark `/nix/store` as hidden, which would then cause `gradm` to get killed by ACL enforcement when it tries to load `ld-linux-x86_64.so` from `/nix/store/...-glibc`. However, it seems as if turning _off_ the learning mode is now broken slightly.
- The `grsec-lock` service is in place and works well. I made a compromise: it is implied by `multi-user` after `sysctl` is run. This means it will always be run immediately upon boot - you _can_ configure options using `boot.kernel.sysctl`, but enforcement of the new policies requires a reboot. This makes it relatively impossible to forget, but still lets you turn off things as you choose when you tweak your setup.
