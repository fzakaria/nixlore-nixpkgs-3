From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: fix unpacking on ZFS Nix store with normalization=formD
Date: Tue, 12 Oct 2021 22:09:15 +0000
Message-ID: <86432.c941638430@nixpkgs.nixlore.dev>
In-Reply-To: <86432@nixpkgs.nixlore.dev>
References: <86432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86432#issuecomment-941638430
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin, back in April 2020, `normalization=formD` was recommended [on the ZFS page of the NixOS wiki](https://nixos.wiki/index.php?title=ZFS&type=revision&diff=4108&oldid=4064), but after my reporting of this problem to @grahamc, it was subsequently removed. So it's unlikely someone else will be bitten by this now.
This said, this PR makes `libsass` more portable, avoiding the trouble of recreating the ZFS pool to reset to the default `normalization=none` (indeed, `normalization=` is a setting only writable when creating a pool).
