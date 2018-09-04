From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_4_18: HID: core: fix grouping by application
Date: Tue, 04 Sep 2018 22:26:37 +0000
Message-ID: <46061.rc215086080@nixpkgs.nixlore.dev>
In-Reply-To: <46061.patch.b2423a375fa8@nixpkgs.nixlore.dev>
References: <46061@nixpkgs.nixlore.dev> <46061.patch.b2423a375fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46061#discussion_r215086080
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14016,6 +14016,18 @@ with pkgs;
> [...]
> +        # https://github.com/NixOS/nixpkgs/issues/45165
> +        # TODO: remove this patch once it is merged upstream and released.
> +        (rec {
> +          name = "hid-core-fix-grouping-by-application";
> +          patch = fetchpatch {
> +            name = name + ".patch";
> +            # https://patchwork.kernel.org/patch/10587369/
> +            url = https://git.kernel.org/pub/scm/linux/kernel/git/jikos/hid.git/patch/?id=0d6c3011409135ea84e2a231b013a22017ff999a;

This patch can be fetched through either https://git.kernel.org/pub/scm/linux/kernel/git/jikos/hid.git/patch/?id=0d6c3011409135ea84e2a231b013a22017ff999a or https://patchwork.kernel.org/patch/10587369/raw/ I'm not sure which one is better to use here as I'm afraid the patchwork link might change over time, and I'm not sure this direct commit link will remain available. The checksum of the URLs differs due to the change in the comments in the header of the patch. @NeQuissimus thoughts?
