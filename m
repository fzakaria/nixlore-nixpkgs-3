From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] abracadabra, libcircle, nfs-ganesha, ntirpc and 4 more: enable strictDeps and structuredAttrs
Date: Tue, 22 Dec 2026 16:34:01 +0000
Message-ID: <605516.rc5020470960@nixpkgs.nixlore.dev>
In-Reply-To: <605516.patch.84ceaba77908@nixpkgs.nixlore.dev>
References: <605516@nixpkgs.nixlore.dev> <605516.patch.84ceaba77908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605516#discussion_r5020470960
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntirpc/package.nix b/pkgs/by-name/nt/ntirpc/package.nix
> @@ -48,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = [
> +    "-DKRB5_C_CONFIG=${lib.getDev krb5}/bin/krb5-config"

This is inconsistent with `nfs-ganesha`: use also `lib.getExe'` here.
