From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make_ext4fs: init at unstable-2017-05-21
Date: Mon, 01 Jun 2020 20:23:02 +0000
Message-ID: <67744.rc433468597@nixpkgs.nixlore.dev>
In-Reply-To: <67744.rc433184321@nixpkgs.nixlore.dev>
References: <67744@nixpkgs.nixlore.dev> <67744.rc433184321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67744#discussion_r433468597
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/make_ext4fs/0001-uuid-add-facilities-to-parse-and-print-UUIDs.patch b/pkgs/tools/filesystems/make_ext4fs/0001-uuid-add-facilities-to-parse-and-print-UUIDs.patch
> @@ -0,0 +1,82 @@
> [...]
> ++	int u = 0;
> ++	for (int i = 0; i < UUID_STR_LEN-1; i++) {
> ++		/* Handles separators */
> ++		if (i == 8 || i == 13 || i == 18 || i == 23) {
> ++			strcpy(result+i, "-");
> ++		}
> ++		else {
> ++			/* This writes \0 at the end of every invocation */

I think this was me being confused at needing to use 3 as the length of the write.
