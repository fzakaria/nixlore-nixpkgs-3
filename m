From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Sat, 04 Apr 2015 16:14:59 +0000
Message-ID: <6952.c89608397@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-89608397
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think ct-ng is now fairly usable stand-alone. It has successfully built all the sample configurations I've tried (which is not to say it'll build any configuration). Two minor annoyances remain:
1. Setting up stdenv/setup causes all make targets to be printed which clutters up the output (particularily when `ct-ng list-samples` is run).
2. Installing multiple of the same type of toolchain fails because they have items with the same name. For example, ct-ng names the binaries of both hard float Arch Linux Arm toolchains (6l and 7l) the same (arm-unknown-linux-gnueabihf-) and then symlinks the "specialized name" to the "generic name".

I've also committed the function that creates derivations from ct-ng config files and the Arch Arm toolchains.
