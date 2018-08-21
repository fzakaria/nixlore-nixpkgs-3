From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mark broken kernel modules on Linux 4.18
Date: Tue, 21 Aug 2018 10:00:35 +0000
Message-ID: <45410.rc211548253@nixpkgs.nixlore.dev>
In-Reply-To: <45410.patch.9f55f04da253@nixpkgs.nixlore.dev>
References: <45410@nixpkgs.nixlore.dev> <45410.patch.9f55f04da253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45410#discussion_r211548253
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/spl/default.nix b/pkgs/os-specific/linux/spl/default.nix
> @@ -51,5 +51,6 @@ stdenv.mkDerivation rec {
>      platforms = platforms.linux;
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ jcumming wizeman wkennington fpletz globin ];
> +    broken = stdenv.lib.versionAtLeast kernel.version "4.18";

This module will be removed eventually when zfs issues a new release, so we do have to put any effort into this one.
