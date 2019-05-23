From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add release test for installing NixOS without internet connection
Date: Thu, 23 May 2019 11:22:44 +0000
Message-ID: <27255.c495177833@nixpkgs.nixlore.dev>
In-Reply-To: <27255@nixpkgs.nixlore.dev>
References: <27255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27255#issuecomment-495177833
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small ping here - I just tried to install 19.03 from the graphical live CD and `nixos-install` is trying to download nix-cache-info (this gracefully continues without it) then some tarball on `http://tarballs.nixos.org/sha256/208bdc0a447e5d59c395cc90ac86c2ba496189a91c20b2990e78a2eb1aad64ad` (no such key, I might have failed to copy but I don't think so), then `https://rt.perl.org/Public/Ticket/Attachment/1502646/807252/0001-Fix-missing-build-dependency-for-pods.patch`, then perl-5.28.1 fails to be built and dependency chain failures lead to no install at all.
the config used is exactly the generated config with `boot.loader.grub.device = "/dev/sda";` uncommented.

(as a side note, `man nixos-install` on the install CD specifies `[{ --max-jobs | -j } number]` which is not recognized)

... And now I have an unbootable laptop without internet

Should I open a separate issue to get 19.03 fixed as it is different from getting QA done?
