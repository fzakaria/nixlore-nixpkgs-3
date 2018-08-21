From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mark broken kernel modules on Linux 4.18
Date: Tue, 21 Aug 2018 10:01:41 +0000
Message-ID: <45410.rc211548544@nixpkgs.nixlore.dev>
In-Reply-To: <45410.patch.8a66aacad75d@nixpkgs.nixlore.dev>
References: <45410@nixpkgs.nixlore.dev> <45410.patch.8a66aacad75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45410#discussion_r211548544
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.6/module.nix b/pkgs/servers/openafs/1.6/module.nix
> @@ -51,7 +51,8 @@ in stdenv.mkDerivation rec {
>      license = licenses.ipl10;
>      platforms = platforms.linux;
>      maintainers = [ maintainers.z77z maintainers.spacefrogg ];
> -    broken = versionOlder kernel.version "3.18";
> +    broken = versionOlder kernel.version "3.18" ||
> +             versionAtLeast kernel.version "4.18";

cc @spacefrogg
