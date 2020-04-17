From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Fri, 17 Apr 2020 21:00:06 +0000
Message-ID: <85334.rc410467243@nixpkgs.nixlore.dev>
In-Reply-To: <85334.patch.ba770e599c34@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev> <85334.patch.ba770e599c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#discussion_r410467243
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0021-add-rootprefix-to-lookup-dir-paths.patch b/pkgs/os-specific/linux/systemd/0021-add-rootprefix-to-lookup-dir-paths.patch
> @@ -0,0 +1,38 @@
> +From 8d1618a97ad08078815f409f03b45aff3ae6bd0a Mon Sep 17 00:00:00 2001
> +From: Andreas Rammhold <andreas@rammhold.de>
> +Date: Thu, 9 May 2019 11:15:22 +0200
> +Subject: [PATCH 21/27] add rootprefix to lookup dir paths
> +
> +systemd does not longer use the UDEVLIBEXEC directory as root for
> +discovery default udev rules. By adding `$out/lib` to the lookup paths

Im still not sure if this is desired behaviour? don't we want to only read `udev` rules from `/etc/`.  e.g. do something similar like we do for `unit` files where we explicitly say which upstream files from the package get `symlinked` into `/etc/udev` ? This is something that has confused me before.   Not something for this PR; but we could open an issue on this
