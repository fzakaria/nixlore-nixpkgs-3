From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.exfat-nofuse: 2018-04-16 -> 2019-09-06
Date: Sat, 14 Sep 2019 04:28:01 +0000
Message-ID: <68647.rc324411767@nixpkgs.nixlore.dev>
In-Reply-To: <68647.patch.8a6e2f5d53a8@nixpkgs.nixlore.dev>
References: <68647@nixpkgs.nixlore.dev> <68647.patch.8a6e2f5d53a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68647#discussion_r324411767
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/exfat/default.nix b/pkgs/os-specific/linux/exfat/default.nix
> @@ -27,18 +27,9 @@ stdenv.mkDerivation rec {
> [...]
> -      sha256 = "0w57pi9h6dwjxfgc3zpwy6sr4zw42hn1zj72f7wgfpqrx6d8xkh5";
> -    } )
> -  ];
> -
>    meta = {
>      description = "exfat kernel module";
> -    homepage = https://github.com/dorimanx/exfat-nofuse;
> +    homepage = https://github.com/AdrianBan/exfat-nofuse;

new trick I learned: `inherit (src.meta) homepage;`
