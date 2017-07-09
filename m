From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Stage 1 error : could not insert 'crc32c_intel': No such device
Date: Sun, 09 Jul 2017 10:38:27 +0000
Message-ID: <25734.c313912090@nixpkgs.nixlore.dev>
In-Reply-To: <25734@nixpkgs.nixlore.dev>
References: <25734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25734#issuecomment-313912090
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, I am running

    $ uname -a
    Linux earth 4.9.36 #1-NixOS SMP Wed Jul 5 12:40:44 UTC 2017 x86_64 GNU/Linux

I believe it [btrfs](https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/nixos/modules/tasks/filesystems/btrfs.nix#L16) that try to load `crc32c` and fallback to `crc32c-generic`

The system, however, doesn't seem to have any noticeable problem other than error message at boot.
