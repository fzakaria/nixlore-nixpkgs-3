From: "SnVIZQ" <SnVIZQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd: Add thin-provisioning-tools binaries
Date: Sun, 18 Oct 2020 07:51:36 +0000
Message-ID: <46541.c711130985@nixpkgs.nixlore.dev>
In-Reply-To: <46541@nixpkgs.nixlore.dev>
References: <46541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46541#issuecomment-711130985
X-GitHub-Login: SnVIZQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried the release-2020.09, nixpkgs.git hash c6fa7bbd61738c3cca99a169c3088361733a256e today.

The boot works, though I see following (transcribed from screen shot so end lines are cut off):
```
Verifying passphrase for /dev/disk/by-uuid/... - success
Starting device mapper and LVM...
    /nix/store/eee...eee-thin-provisioning-tools-0.9.0/bin/cache_check: execvp fail...
    WARNING: Check is skipped, please install recommended missing binary /nix/store/eee...eee-thin-provisioning-tools-0.9.0/bin/cache_check!
    4 logical volume(s) in volume group "vg" now active
...
```
The cache check is skipped but it doesn't seem to be critical for the boot to progress.
