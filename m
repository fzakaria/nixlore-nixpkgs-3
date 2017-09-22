From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fileystems: Fix boot fails with encrypted fs
Date: Fri, 22 Sep 2017 10:25:26 +0000
Message-ID: <29344.c331410850@nixpkgs.nixlore.dev>
In-Reply-To: <29344@nixpkgs.nixlore.dev>
References: <29344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29344#issuecomment-331410850
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would also be possible, but would add a dependency from the initrd luks module to the fileSystems module.  personally find that less elegant, but it might still be the better solution.

The patch doesn't need additional configuration by the user, the flag is set internally in nixos/modules/system/boot/luksroot.nix
