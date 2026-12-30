From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Wed, 30 Dec 2026 00:48:03 +0000
Message-ID: <566223.c8205229470@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-8205229470
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@81reap `modprobeSha256` is now a required argument on `generic` / `mkDriver`, so omitting it fails directly with a missing-argument error instead of `lib.meta.getExe'` receiving `null`.

The release notes in `nixos/doc/manual/release-notes/rl-2705.section.md` also cover both breaking changes for custom `mkDriver` configs (`modprobeSha256` being required and `openSha256` needing to be recomputed). Let me know if anything else looks missing.
