From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make_ext4fs: init at unstable-2017-05-21
Date: Mon, 01 Jun 2020 11:28:14 +0000
Message-ID: <67744.rc433181455@nixpkgs.nixlore.dev>
In-Reply-To: <67744.patch.b9f161cd9531@nixpkgs.nixlore.dev>
References: <67744@nixpkgs.nixlore.dev> <67744.patch.b9f161cd9531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67744#discussion_r433181455
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/make_ext4fs/0001-uuid-add-facilities-to-parse-and-print-UUIDs.patch b/pkgs/tools/filesystems/make_ext4fs/0001-uuid-add-facilities-to-parse-and-print-UUIDs.patch
> @@ -0,0 +1,82 @@
> [...]
> ++	}
> ++}
> ++
> ++void uuid_to_string(const uint8_t uuid [16], char result [UUID_STR_LEN])
> ++{
> ++	/* Index in uuid */
> ++	int u = 0;
> ++	for (int i = 0; i < UUID_STR_LEN-1; i++) {

The rest of this codebase seems to declare `int i` before the loop. Apparently doing it the way you do here is a C99 feature, which they might be trying to avoid.
