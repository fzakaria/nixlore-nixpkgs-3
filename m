From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Tue, 15 Dec 2026 22:58:26 +0000
Message-ID: <601905.rc4938147119@nixpkgs.nixlore.dev>
In-Reply-To: <601905.rc4937058560@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.rc4937058560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4938147119
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -86,19 +57,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    libuuid
> +    util-linuxMinimal
>      zstd
>      zlib
> -    attr
> -    udev
> -  ]
> -  ++ lib.optional fuseSupport fuse3;

if we just need libssytemd, can we not use systemdLibs?
