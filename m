From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mark broken kernel modules on Linux 4.18
Date: Tue, 21 Aug 2018 10:00:56 +0000
Message-ID: <45410.rc211548340@nixpkgs.nixlore.dev>
In-Reply-To: <45410.patch.dd2f3fd8f8f8@nixpkgs.nixlore.dev>
References: <45410@nixpkgs.nixlore.dev> <45410.patch.dd2f3fd8f8f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45410#discussion_r211548340
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/exfat/default.nix b/pkgs/os-specific/linux/exfat/default.nix
> @@ -33,5 +33,6 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.gpl2;
>      maintainers = with lib.maintainers; [ makefu ];
>      platforms = lib.platforms.linux;
> +    broken = stdenv.lib.versionAtLeast kernel.version "4.18";

cc @makefu
