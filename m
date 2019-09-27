From: "ihnorton" <ihnorton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Fri, 27 Sep 2019 18:29:17 +0000
Message-ID: <67187.c536050061@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-536050061
X-GitHub-Login: ihnorton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @CMCDragonkai, up until now I don't know of anyone else who has tested TileDB on ZFS. However, I just ran some tests with the build and test directories stored on a ZFS partition (attached to the same AMD EPYC / Amazon EC2 instance -- `m4a.2xlarge` instance type with ubuntu 18.04 host; 8 cores; 32 GB RAM). All of the tests succeeded:

- 64 runs of the full test suite with 4 x 16 parallelism (CPUs were pegged at 100% most of the time)
- 1000 runs of the consolidation tests only, with 8x parallelism (the consolidation tests seem to be the most problematic in the logs you and @Rakesh4G have posted)

The above was a standalone build using the default ubuntu toolchain.

I also reinstalled nix-shell with the ZFS partition as `/nix`, and nixpkgs under `/nix/nixpkgs`. Then I ran `nix-env -f /nix/nixpkgs -iA tiledb` (as in [this comment](https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-527105317)), and all tests succeeded. I only ran this once, as I'm not sure where nix-build puts the `tiledb_unit` executable (perhaps it only saves the install by-products).

Given the above, it seems the remaining variables I cannot replicate are:

- Ryzen (it is unclear to me what is the exact difference between your Ryzen model and the `AMD EPYC 7571` CPU I have)
- native NixOS plus ZFS (rather than only nix-shell)

If there is any possibility to give me remote access to such a system as you are using, I could try to debug further that way. (if that is a possibility, and you want to contact me off-github, please email `isaiah {at} tiledb.io`)
