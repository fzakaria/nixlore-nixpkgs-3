From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: handle ide diskInterface properly
Date: Sun, 27 Dec 2026 15:20:40 +0000
Message-ID: <605056.c8123657076@nixpkgs.nixlore.dev>
In-Reply-To: <605056@nixpkgs.nixlore.dev>
References: <605056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605056#issuecomment-8123657076
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hit this same bug recently and started fixing it, but then found that qemu aarch64 has no built-in ide bus, and so ended up adding ahci support instead in #607912.
> 
> Does ahci work for your usecase too? If so, maybe we can drop this ide enum value (I have a draft in #607942) since it's been broken since 2019 anyway.

AHCI seems to work as well but why not keep both, it's quite straightforward.
