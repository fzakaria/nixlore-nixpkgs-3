From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Wed, 25 Nov 2015 04:25:07 +0000
Message-ID: <5829.c159488565@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-159488565
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like modesetting gone awry. Try adding:

`nomodeset i915.modeset=0 nouveau.modeset=0`

To the kernel command line before exiting grub. 

(source https://wiki.archlinux.org/index.php/Kernel_mode_setting)
