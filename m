From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wootility: add darwin support; wootility: 5.4.2 -> 5.4.3; wootility: add debtquity as maintainer
Date: Fri, 04 Dec 2026 21:08:35 +0000
Message-ID: <593907.rc4805986196@nixpkgs.nixlore.dev>
In-Reply-To: <593907.patch.d094e27230c9@nixpkgs.nixlore.dev>
References: <593907@nixpkgs.nixlore.dev> <593907.patch.d094e27230c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593907#discussion_r4805986196
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204210835.7Lv07MEcV-2p1K1vMnUNENEOIoNarwgwVOGPMxd378U@z>

> diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
> @@ -1,51 +1,108 @@
> [...]
> +  passthru.updateScript = ./update.sh;
>  
>    meta = {
>      homepage = "https://wooting.io/wootility";
>      description = "Customization and management software for Wooting keyboards";
> -    platforms = lib.platforms.linux;
> +    changelog = "https://wooting.io/wootility/changelogs/${version}";
> +    platforms = lib.platforms.unix;

This should probably only be x86_64 linux and arm64 darwin
