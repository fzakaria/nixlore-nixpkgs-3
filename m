From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [feature request] render additional grub loopback.cfg on live ISO
Date: Sat, 21 Sep 2019 10:40:55 +0000
Message-ID: <67627.c533787537@nixpkgs.nixlore.dev>
In-Reply-To: <67627@nixpkgs.nixlore.dev>
References: <67627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67627#issuecomment-533787537
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little update: 
I now have a sufficient test environment
booting the default grub config from the iso with just loading /EFI/boot/grub.cfg brings me successfully to stage-1 of the init process. then it fails because it can't find the root device.
Next step is to implement something like the `findiso=/path/to/iso` parameter in the stage-1 of nixos
