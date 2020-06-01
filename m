From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make_ext4fs: init at unstable-2017-05-21
Date: Mon, 01 Jun 2020 11:34:04 +0000
Message-ID: <67744.rc433183740@nixpkgs.nixlore.dev>
In-Reply-To: <67744.patch.b9f161cd9531@nixpkgs.nixlore.dev>
References: <67744@nixpkgs.nixlore.dev> <67744.patch.b9f161cd9531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67744#discussion_r433183740
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/make_ext4fs/0002-make_ext4fs-allow-setting-a-specific-UUID.patch b/pkgs/tools/filesystems/make_ext4fs/0002-make_ext4fs-allow-setting-a-specific-UUID.patch
> @@ -0,0 +1,129 @@
> [...]
> + 	strncpy(sb->s_volume_name, info.label, sizeof(sb->s_volume_name));
> + 	memset(sb->s_last_mounted, 0, sizeof(sb->s_last_mounted));
> +@@ -521,6 +527,11 @@ int read_ext(int fd, int verbose)
> + 		printf("    Inodes per group: %d\n", info.inodes_per_group);
> + 		printf("    Inode size: %d\n", info.inode_size);
> + 		printf("    Label: %s\n", info.label);
> ++		if (info.with_uuid) {
> ++			char uuid[UUID_STR_LEN] = "";

You could use `char uuid[UUID_STR_LEN] = { 0 };` to initialize char arrays.
