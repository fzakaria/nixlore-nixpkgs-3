From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tetrio-plus: add darwin support
Date: Thu, 31 Dec 2026 13:25:09 +0000
Message-ID: <609806.rc5109501342@nixpkgs.nixlore.dev>
In-Reply-To: <609806.patch.26476845071e@nixpkgs.nixlore.dev>
References: <609806@nixpkgs.nixlore.dev> <609806.patch.26476845071e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609806#discussion_r5109501342
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231132509.LPcqtQTOElrNbSG0XLSpw5oMFFlDYLewjxohWFIIeAs@z>

> diff --git a/pkgs/by-name/te/tetrio-plus/package.nix b/pkgs/by-name/te/tetrio-plus/package.nix
> @@ -105,6 +119,6 @@ stdenv.mkDerivation (finalAttrs: {
>        lib.licenses.unfree
>      ];
>      maintainers = with lib.maintainers; [ huantian ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

`inherit (tetrio-desktop.meta) platforms;` maybe?
