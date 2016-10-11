From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install NixOS on Thinkpad x1 carbon
Date: Tue, 11 Oct 2016 22:45:16 +0000
Message-ID: <19440.c253069509@nixpkgs.nixlore.dev>
In-Reply-To: <19440@nixpkgs.nixlore.dev>
References: <19440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19440#issuecomment-253069509
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I also encountered that error when installing NixOS -- the one about needing a BOOT partition for grub to work with GPT....

And the solution was to do exactly what it indicated:

Create a partition on the device I was trying to install grub onto (/dev/sda it looks like for you), I made mine 5MB, and set the partition type to "BIOS boot" (using cfdisk).  I used the rest as my partition for NixOS, I'm not sure what you're putting on /dev/sda (an efi partition?) but use the rest of it as you see fit.

After that, my install worked as expected... hopefully yours will too!

Hope this helps! :)
