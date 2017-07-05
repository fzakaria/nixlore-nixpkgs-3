From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvgrub_image: add package
Date: Wed, 05 Jul 2017 11:46:58 +0000
Message-ID: <25724.rc125621257@nixpkgs.nixlore.dev>
In-Reply-To: <25724.rc125166150@nixpkgs.nixlore.dev>
References: <25724@nixpkgs.nixlore.dev> <25724.rc125166150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25724#discussion_r125621257
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/pvgrub_image/configs/grub.cfg b/pkgs/tools/misc/grub/pvgrub_image/configs/grub.cfg
> @@ -0,0 +1,9 @@
> +if search -s -f /boot/grub/grub.cfg ; then
> +	echo "Reading (${root})/boot/grub/grub.cfg"

My understanding is that it is a convenience feature, which allows you to have a separate `/boot` partition and still use the same pre-built pvgrub image, as explained on the [Xen project wiki](https://wiki.xen.org/wiki/PvGrub2):
>  Bootstrapping into this more complex grub.cfg allows us to cope with guests which have a separate /boot partition by searching for a file named /boot/grub/grub.cfg or /grub/grub.cfg on any partition. Note that ${root} is set by the search command and should be entered literally, not substituted while creating this file.

Since the Xen project wiki is advocating for this solution, I would recommend keeping it.
