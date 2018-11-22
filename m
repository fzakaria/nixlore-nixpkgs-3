From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LizardFS: 3.11.3 -> 3.12.0, add Berkeley DB support
Date: Thu, 22 Nov 2018 10:26:07 +0000
Message-ID: <50904.rc235672454@nixpkgs.nixlore.dev>
In-Reply-To: <50904.patch.34f2931037c7@nixpkgs.nixlore.dev>
References: <50904@nixpkgs.nixlore.dev> <50904.patch.34f2931037c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50904#discussion_r235672454
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/lizardfs/default.nix b/pkgs/tools/filesystems/lizardfs/default.nix
> @@ -16,28 +18,37 @@
> [...]
>      ];
>  
> +  patches = [
> +    ./remove-download-external.patch
> +  ];
> +
> +  postUnpack = ''
> +    ls -lh

This line can be removed?
