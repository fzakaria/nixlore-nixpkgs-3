From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mark broken kernel modules on Linux 4.18
Date: Tue, 21 Aug 2018 10:06:28 +0000
Message-ID: <45410.rc211549854@nixpkgs.nixlore.dev>
In-Reply-To: <45410.rc211548392@nixpkgs.nixlore.dev>
References: <45410@nixpkgs.nixlore.dev> <45410.rc211548392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45410#discussion_r211549854
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/beegfs/kernel-module.nix b/pkgs/os-specific/linux/beegfs/kernel-module.nix
> @@ -41,5 +41,6 @@ in stdenv.mkDerivation {
>      platforms = [ "i686-linux" "x86_64-linux" ];
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ markuskowa ];
> +    broken = stdenv.lib.versionAtLeast kernel.version "4.18";

Thanks for the heads up. I'll keep an eye on the issue.
