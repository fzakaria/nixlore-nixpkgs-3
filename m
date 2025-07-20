From: "Electrostasy" <Electrostasy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: create subvols automatically
Date: Sun, 20 Jul 2025 17:11:38 +0000
Message-ID: <368449.c3094655719@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-3094655719
X-GitHub-Login: Electrostasy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250720171138.qKdUDNhTz_TCmhFpl2pw7Vf6l2FEy8BalxJHAwTlQ5E@z>

More on that from `man tmpfiles.d`, regarding the `v` type specifically:
> Create a subvolume if the path does not exist yet, the file system supports subvolumes (btrfs), and the system itself is installed into a subvolume (specifically: the root directory / is itself a subvolume). Otherwise, create a normal directory, in the same way as d.

This means that if the root filesystem does not support subvolumes (like in the case of tmpfs), then the subvolumes created by systemd-tmpfiles will be regular directories.
