From: "clayt0nk" <clayt0nk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-minimal-17.09 fails to boot from USB
Date: Tue, 03 Apr 2018 00:51:10 +0000
Message-ID: <38116.c378093135@nixpkgs.nixlore.dev>
In-Reply-To: <38116@nixpkgs.nixlore.dev>
References: <38116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38116#issuecomment-378093135
X-GitHub-Login: clayt0nk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next issue I think is also documentation, so I will keep it here: per docs I used fdisk to create a very simple partitioning scheme for my first try: one swap partition and one partition for everything else. I then started the install and everything was great (if very, very slow) until near the end when I hit a grub error. I did not preserve the actual error text, but the gist was, by accepting fdisk's default suggestions for where to put the partitions, I ended up with no (or not enough) space between the MBR and the first partition. Apparently grub2 needs a bit of empty space there, and the install failed there. This also needs to be in the docs. So I modified the configuration to use grub1 instead, and that leads me to my next problem....
