From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: move XFS_FS to extra kernel config, add additional platform with USER_NS support
Date: Tue, 24 Sep 2013 10:46:26 +0000
Message-ID: <1006.c24992845@nixpkgs.nixlore.dev>
In-Reply-To: <1006@nixpkgs.nixlore.dev>
References: <1006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1006#issuecomment-24992845
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this is not a platform-specific feature. It seems wrong to me to have "platforms" like `pc_simplekernel` and `pc_userns`.

You could either use the extraConfig parameter to add a new kernel variant (check linux_3_2_apparmor in all-packages.nix for an example), or add some global Nixpkgs config parameter like `config.linux.enableUserNamespaces` which could then be used in `common-config.nix`.

OTOH, if this is all fixed in Linux 3.12 as Mathijs says, it might be easier to use that.
