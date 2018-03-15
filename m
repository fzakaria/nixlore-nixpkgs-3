From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Thu, 15 Mar 2018 09:24:00 +0000
Message-ID: <32588.c373312084@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-373312084
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup: did you try this change: `boot.initrd.availableKernelModules` -> `boot.initrd.kernelModules`? for me this solved the issue. also maybe try another option: `rootdelay=10` or `rootwait` in `boot.kernelParams`, as it's implemented for such purposes. the `boot.initrd.postDeviceCommands = "sleep 1s"` is just an ugly hack that i used temporarily to find a proper fix.
