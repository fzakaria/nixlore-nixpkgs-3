From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fstrim: Add service
Date: Mon, 29 May 2017 18:00:38 +0000
Message-ID: <26205.c304708475@nixpkgs.nixlore.dev>
In-Reply-To: <26205@nixpkgs.nixlore.dev>
References: <26205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26205#issuecomment-304708475
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Thank you much! Let's try it.
1. At least for me, in `utillinux` package, `$out` in `configureFlags` is mistakenly not evaluated: https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/util-linux/default.nix#L36
   ```
   configuring
   fixing libtool script ./config/ltmain.sh
   configure flags:
   ...
   --with-systemdsystemunitdir=$out/lib/systemd/system/
   ```
   so units are not shipped. Possible fix pushed, please correct if needed.
2. Besides `systemd.packages = [ pkgs.utillinux ];` I heard that an additional explicit `wantedBy` is needed in NixOS to deal dependencies, or am I wrong?
