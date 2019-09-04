From: "ihnorton" <ihnorton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: init at 1.6.3
Date: Wed, 04 Sep 2019 15:45:32 +0000
Message-ID: <67187.c527960850@nixpkgs.nixlore.dev>
In-Reply-To: <67187@nixpkgs.nixlore.dev>
References: <67187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67187#issuecomment-527960850
X-GitHub-Login: ihnorton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general differences I can see are:
- CPU: however, if I understand correctly, they are both Ryzen generation
- you are using ZFS. It's hard to imagine this could be the problem without much larger problems manifesting elsewhere (TileDB is using POSIX file operations)
- ~~NixOS unstable version~~ -- just tested in `nixos-19.09pre191505.7d5375ebf4c-x86_64-linux.ova` in a local VM: still works fine.

It's clear *something* strange is happening, we're just not sure how else to debug it at this point.
