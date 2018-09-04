From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_4_18: HID: core: fix grouping by application
Date: Tue, 04 Sep 2018 23:40:17 +0000
Message-ID: <46061.rc215098349@nixpkgs.nixlore.dev>
In-Reply-To: <46061.rc215086080@nixpkgs.nixlore.dev>
References: <46061@nixpkgs.nixlore.dev> <46061.rc215086080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46061#discussion_r215098349
X-GitHub-Login: NeQuissimus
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

If you're unsure, just bring the patch into the tree, so we have a local versions. I would imagine the git.kernel.org version to be the preferable solution, though.
