From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer ISO stuck in stage1 when booted from (micro) SD card
Date: Sun, 01 Sep 2019 12:51:39 +0000
Message-ID: <67821.c526916471@nixpkgs.nixlore.dev>
In-Reply-To: <67821@nixpkgs.nixlore.dev>
References: <67821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67821#issuecomment-526916471
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you run 19.09 on the device and check the module in use with `lsusb`?
You can then verify if it was loaded by inspecting `/proc/modules` (I doubt there is lsmod in the initrd) on 19.09 when booting with `boot.debug1devices`
