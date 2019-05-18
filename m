From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-file-transfer: 3.7 -> 3.8
Date: Sat, 18 May 2019 16:53:53 +0000
Message-ID: <61674.rc285348770@nixpkgs.nixlore.dev>
In-Reply-To: <61674.patch.8857abb3b687@nixpkgs.nixlore.dev>
References: <61674@nixpkgs.nixlore.dev> <61674.patch.8857abb3b687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61674#discussion_r285348770
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/android-file-transfer/default.nix b/pkgs/tools/filesystems/android-file-transfer/default.nix
> @@ -1,22 +1,26 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "whoozle";
>      repo = "android-file-transfer-linux";
>      rev = "v${version}";
>      sha256 = "0a388pqc0azgn0wy85wb1mjk3b5zb6vcr58l4warwfzhca400zn0";
>    };
> +
>    buildInputs = [ cmake fuse readline pkgconfig qtbase ];

cmake and pkgconfig belong to `nativeBuildInputs` / probably readline too
