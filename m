From: "clayt0nk" <clayt0nk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-minimal-17.09 fails to boot from USB
Date: Wed, 04 Apr 2018 08:34:27 +0000
Message-ID: <38116.c378523816@nixpkgs.nixlore.dev>
In-Reply-To: <38116@nixpkgs.nixlore.dev>
References: <38116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38116#issuecomment-378523816
X-GitHub-Login: clayt0nk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now have a minimal NixOS successfully booting. A grub 1 install repeatedly failed, so I redid the disk partitioning and started from scratch. I forget what the exact value of the fdisk default for the starting point of the first partition was, but I did calculate that it was only leaving about 1M empty at the beginning of the disk. I multiplied that by ten, ie. left about 10M, and this time grub2 was able to do it's thing without dying.
