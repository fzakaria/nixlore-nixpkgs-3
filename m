From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot after upgrade and *none* of the 15 other versions work either
Date: Sat, 14 May 2016 10:18:30 +0000
Message-ID: <14789.c219212557@nixpkgs.nixlore.dev>
In-Reply-To: <14789@nixpkgs.nixlore.dev>
References: <14789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14789#issuecomment-219212557
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this issue too, but I'm on NixOS 15.09. I didn't notice anything bad during "nixos-rebuild switch". Rebooted and none of the grub entries worked. All "linux" and "initrd" entries were missing "/nix/store/" prefix; instead they had just two slashes "//" (so the system couldn't find the file(s) and failed to boot). Editing the command line in grub worked, booted and ran "nixos-rebuild switch" again. Now grub entries are fixed. Scary.

UPDATE: I don't use ZFS (I use ext4). I haven't changed my config in any way I can understand will have any effect on this issue. I just added some extraConfig lines to my kernel config and rebuilt. My two previous generations are 1 and 3 days old.

UPDATE2: I'm on "git describe"=15.09-713-g4245d58. The same commit broke my grub entries and later fixed with a 2nd "nixos-rebuild switch".
