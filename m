From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reverts kernel bump + patch
Date: Sat, 02 Feb 2019 19:06:58 +0000
Message-ID: <55092.c459990707@nixpkgs.nixlore.dev>
In-Reply-To: <55092@nixpkgs.nixlore.dev>
References: <55092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55092#issuecomment-459990707
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to have broken my build for the kernel? Reverting through `git revert -m 1` fixes it so I'm assuming it's because of this PR.
```
builder for '/nix/store/lmp0j2b4kx5nwpn1ckj43s2py7y7234k-linux-config-4.20.6.drv' failed with exit code 1; last 10 log lines:
  Hunk #1 succeeded at 48 (offset 9 lines).
  applying patch /nix/store/h4c3bag6lv3y47sbx83339xnalmlmdmg-modinst-arg-list-too-long.patch
  patching file scripts/Makefile.modinst
  Hunk #1 succeeded at 10 (offset 1 line).
  applying patch /nix/store/gmlkhdbh9z62q8y7fs5g6839923yvs4q-0005-mmc-sdhci-iproc-handle-mmc_of_parse-errors-during-pr.patch
  patching file drivers/mmc/host/sdhci-iproc.c
  Reversed (or previously applied) patch detected!  Assume -R? [n]
  Apply anyway? [n]
  Skipping patch.
  1 out of 1 hunk ignored -- saving rejects to file drivers/mmc/host/sdhci-iproc.c.rej
cannot build derivation '/nix/store/zj6pxjc7d257mdh3vgqmnwcxhhrm0k75-linux-4.20.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2fd8ghwb66zm6lscnqynryrj2cf7y2dg-nixos-system-nixos-19.03.git.4de9ef1.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/2fd8ghwb66zm6lscnqynryrj2cf7y2dg-nixos-system-nixos-19.03.git.4de9ef1.drv' failed
```
