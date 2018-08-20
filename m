From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck is not run automatically for non-root filesystems
Date: Mon, 20 Aug 2018 05:17:58 +0000
Message-ID: <29139.c414199794@nixpkgs.nixlore.dev>
In-Reply-To: <29139@nixpkgs.nixlore.dev>
References: <29139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29139#issuecomment-414199794
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! Looking forward to getting this merged.

A more careful and "nixos-way" approach to this would be to introduce an additional special fstab option `fsck-program` to pass the location of the relevant `fsck` program, for systemd-fstab-generator to use when checking for existence of the `fsck` program, and for `systemd-fsck` to invoke. But this would require too many changes, especially since `systemd-fsck` currently does not access `/etc/fstab` and will need to be modified to do it.
