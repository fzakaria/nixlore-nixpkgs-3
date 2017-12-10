From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Sun, 10 Dec 2017 02:03:09 +0000
Message-ID: <32405.c350519659@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-350519659
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could set 

    boot.supportedFilesystems = lib.mkForce [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" ];

Or don't use `installation-cd-base.nix` at all and define your base configuration.
