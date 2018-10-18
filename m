From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Openafs security updates
Date: Thu, 18 Oct 2018 11:00:40 +0000
Message-ID: <48571.rc226260803@nixpkgs.nixlore.dev>
In-Reply-To: <48571.rc226236302@nixpkgs.nixlore.dev>
References: <48571@nixpkgs.nixlore.dev> <48571.rc226236302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48571#discussion_r226260803
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.6/module.nix b/pkgs/servers/openafs/1.6/module.nix
> @@ -51,8 +51,8 @@ in stdenv.mkDerivation rec {
>      license = licenses.ipl10;
>      platforms = platforms.linux;
>      maintainers = [ maintainers.z77z maintainers.spacefrogg ];
> -    broken = versionOlder kernel.version "3.18" ||
> -             versionAtLeast kernel.version "4.18";
> +    broken = versionOlder kernel.version "3.18"
> +             || stdenv.targetPlatform.isAarch64;

Please keep this line as it is and set `defaultText` in the manual to fix evaluation.
