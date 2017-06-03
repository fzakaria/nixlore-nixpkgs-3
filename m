From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcache udev rules not installed outside initrd
Date: Sat, 03 Jun 2017 15:59:40 +0000
Message-ID: <26281.c305983878@nixpkgs.nixlore.dev>
In-Reply-To: <26281@nixpkgs.nixlore.dev>
References: <26281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26281#issuecomment-305983878
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, that would do it. In my case I'm also running LVM, but I have a LUKS layer (named `/dev/mapper/crypt0`) in between. The UUID of the symlink that points to `/dev/bcache0` is the one shown by `cryptsetup luksDump /dev/bcache0`. I do *not* have any UUID symlink pointing to my `crypt0` device, which is formatted as an LVM physical volume.
