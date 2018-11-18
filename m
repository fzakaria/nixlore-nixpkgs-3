From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix `cryptodev` fallout
Date: Sun, 18 Nov 2018 10:52:36 +0000
Message-ID: <50558.rc234438677@nixpkgs.nixlore.dev>
In-Reply-To: <50558.patch.7c4801501997@nixpkgs.nixlore.dev>
References: <50558@nixpkgs.nixlore.dev> <50558.patch.7c4801501997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50558#discussion_r234438677
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14547,6 +14538,7 @@ with pkgs;
>    # The current default kernel / kernel modules.
>    linuxPackages = linuxPackages_4_14;
>    linux = linuxPackages.kernel;
> +  cryptodev = linuxPackages.cryptodev;

This marked as broken for our current kernel, which is newer then 4.13.
Maybe this should use an older version?
