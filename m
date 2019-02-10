From: "kaygdotorg" <kaygdotorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS dataset with specified non-legacy mount point does not automount
Date: Sun, 10 Feb 2019 19:30:08 +0000
Message-ID: <27183.c462163665@nixpkgs.nixlore.dev>
In-Reply-To: <27183@nixpkgs.nixlore.dev>
References: <27183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27183#issuecomment-462163665
X-GitHub-Login: kaygdotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, one possible workaround for using zfs native mounts is adding only the root filesystem mountpoint to /etc/nixos/hardware-configuration.nix (just so it doesn't throw an error) and rebuilding your system with zfs datasets (including the root dataset) set to native mounts.
