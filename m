From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ATI driver trouble
Date: Thu, 27 Jun 2013 16:14:39 +0000
Message-ID: <687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/687
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having trouble with ati_nonfree video driver.
After rebuild and restart of computer
I saw the frozen random colored pixels screen,
like you see on the old analog TV when it has no usable signal.

After hours of debugging and searching for solution
I finally got it with a lot of help from aszlig and vcunat.

vcunat even written me a patch: http://sprunge.us/IGdO
and for safe keeping: https://gist.github.com/matejc/5877641

I then only hard coded the driver to this one:

http://support.amd.com/us/gpudownload/linux/Pages/radeon_linux.aspx
direct link:
http://www2.ati.com/drivers/linux/amd-driver-installer-catalyst-13-4-linux-x86.x86_64.zip

And with combination with this line in configuration.nix:
hardware.firmware = [ pkgs.radeonR600 pkgs.radeonR700 ];

Pros:
It now works! :)

Cons:
It works only with 3.2 kernel,
with 3.4, 3.7, 3.8 and 3.9 there is the same result
as written on beginning of this ticket. 

I have to thank for the help on the IRC to aszlig and vcunat for the patch.
I didn't create a push request, because I do not have time right now,
so I opened a ticket and even this one with delay - sorry.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/687
