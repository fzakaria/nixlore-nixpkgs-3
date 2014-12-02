From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/generate-config: Don't generate swap devices
Date: Tue, 02 Dec 2014 13:06:47 +0000
Message-ID: <5202.c65227754@nixpkgs.nixlore.dev>
In-Reply-To: <5202@nixpkgs.nixlore.dev>
References: <5202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5202#issuecomment-65227754
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand it correctly, to work around the problems, we want to avoid the fstab entries for swap; and any found swap-type partitions are automagically used by systemd anyway. However, this is not a thing of the config generator, but of fstab generator.
