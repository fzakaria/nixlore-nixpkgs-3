From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mark broken kernel modules on Linux 4.18
Date: Tue, 21 Aug 2018 10:01:23 +0000
Message-ID: <45410.rc211548459@nixpkgs.nixlore.dev>
In-Reply-To: <45410.patch.54903b3c1210@nixpkgs.nixlore.dev>
References: <45410@nixpkgs.nixlore.dev> <45410.patch.54903b3c1210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45410#discussion_r211548459
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tbs/default.nix b/pkgs/os-specific/linux/tbs/default.nix
> @@ -59,5 +59,6 @@ in stdenv.mkDerivation {
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ ck3d ];
>      priority = -1;
> +    broken = stdenv.lib.versionAtLeast kernel.version "4.18";

cc @ck3d
