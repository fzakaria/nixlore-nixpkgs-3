From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Sun, 01 Dec 2019 17:17:05 +0000
Message-ID: <51721.rc352359368@nixpkgs.nixlore.dev>
In-Reply-To: <51721.patch.a91b974e6b89@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.patch.a91b974e6b89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r352359368
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3393,6 +3393,12 @@ in
>      inherit (darwin) locale;
>    };
>  
> +  gawk-with-extensions = callPackage ../tools/text/gawk/gawk-with-extensions.nix {
> +    extensions = [ gawkextlib ];

This doesn't work anymore since gawkextlib is now a wrapper for `gawk`.
