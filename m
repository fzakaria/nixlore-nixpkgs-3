From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] zfs: refactor - adding new option for support of new native encryption format
Date: Sat, 03 Feb 2018 23:10:24 +0000
Message-ID: <34559.rc165828167@nixpkgs.nixlore.dev>
In-Reply-To: <34559.patch.8985505f836c@nixpkgs.nixlore.dev>
References: <34559@nixpkgs.nixlore.dev> <34559.patch.8985505f836c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34559#discussion_r165828167
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -175,4 +176,28 @@ in {
>  
>      spl = splUnstable;
>    };
> +
> +  zfsCryptoStability = common {

This should be `zfsUnstable`. The other version should be called `zfsLegacyCrypto`.
