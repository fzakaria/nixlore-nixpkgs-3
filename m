From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvgrub_image: add package
Date: Wed, 05 Jul 2017 11:08:33 +0000
Message-ID: <25724.rc125614890@nixpkgs.nixlore.dev>
In-Reply-To: <25724.rc125166150@nixpkgs.nixlore.dev>
References: <25724@nixpkgs.nixlore.dev> <25724.rc125166150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25724#discussion_r125614890
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/pvgrub_image/configs/grub.cfg b/pkgs/tools/misc/grub/pvgrub_image/configs/grub.cfg
> @@ -0,0 +1,9 @@
> +if search -s -f /boot/grub/grub.cfg ; then
> +	echo "Reading (${root})/boot/grub/grub.cfg"

The parentheses are here to match Grub's config file syntax. In fact, the file has been taken from [here](https://wiki.xen.org/wiki/PvGrub2). If you think that there is a good reason to remove them, then of course I can do it.
