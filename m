From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add pcre2 support
Date: Sun, 06 Aug 2017 19:38:21 +0000
Message-ID: <27962.rc131550569@nixpkgs.nixlore.dev>
In-Reply-To: <27962.rc131543910@nixpkgs.nixlore.dev>
References: <27962@nixpkgs.nixlore.dev> <27962.rc131543910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27962#discussion_r131550569
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -70,7 +72,9 @@ stdenv.mkDerivation {
>    # so that `SPARSE_FLAGS' corresponds to the current architecture...
>    #doCheck = true;
>  
> -  installFlags = "NO_INSTALL_HARDLINKS=1";
> +  installFlags = "NO_INSTALL_HARDLINKS=1"
> +    + (if withpcre2 then " USE_LIBPCRE2=1" else "");

No, libpcre (1) is in the closure ATM.  Version 2 is rather new and rarely used so far.
