From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make_ext4fs: init at unstable-2017-05-21
Date: Mon, 01 Jun 2020 11:30:34 +0000
Message-ID: <67744.rc433182345@nixpkgs.nixlore.dev>
In-Reply-To: <67744.patch.b9f161cd9531@nixpkgs.nixlore.dev>
References: <67744@nixpkgs.nixlore.dev> <67744.patch.b9f161cd9531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67744#discussion_r433182345
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/make_ext4fs/0001-uuid-add-facilities-to-parse-and-print-UUIDs.patch b/pkgs/tools/filesystems/make_ext4fs/0001-uuid-add-facilities-to-parse-and-print-UUIDs.patch
> @@ -0,0 +1,82 @@
> [...]
> ++	int u = 0;
> ++	if (strlen(input) != UUID_STR_LEN-1) {
> ++		fprintf(stderr, "UUID MUST be in the format 00112233-4455-6677-8899-AABBCCDDEEFF.\n");
> ++		abort();
> ++	}
> ++	for (int i = 0; i < UUID_STR_LEN - 1; i++) {
> ++		if (i == 8 || i == 13 || i == 18 || i == 23) {
> ++			/* Skip hyphens */

Instead of this "empty if -> else", you could just be doing an if !(). Not sure what's better style, though.
