From: "plutotulp" <plutotulp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: install-grub.pl fails during "nixos-rebuild boot" on 16.03
Date: Fri, 24 Jun 2016 16:00:27 +0000
Message-ID: <14831.c228385699@nixpkgs.nixlore.dev>
In-Reply-To: <14831@nixpkgs.nixlore.dev>
References: <14831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14831#issuecomment-228385699
X-GitHub-Login: plutotulp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally got around to learning how to mutate and test install-grub.pl. The script succeeded when I changed this bit:

`my ($status, @devInfo) = runCommand("blkid -o export @{[$fs->device]}");
if ($status != 0) {
  die "Failed to get blkid info for @{[$fs->mount]} on @{[$fs->device]}";
}`

into this

`my ($status, @devInfo) = runCommand("/run/currrent-system/sw/bin/blkid -o export @{[$fs->device]}");
if ($status != 0) {
  die "Failed to get blkid info for @{[$fs->mount]} on @{[$fs->device]}";
}`

So, I hard coded a full path for the "blkid" executable. So, perhaps the PATH isn't quite correct after all? I did dump the path to stderr, and it did include the "bin" dir of the version of util-linux used in 16.09. And as far as I can tell, the way the path is set to include util-linux didn't really change between 15.09 and 16.03.

So, I kind of got progress, but then I don't understand why yet.
