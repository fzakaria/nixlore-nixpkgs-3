From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add pcre2 support
Date: Sun, 06 Aug 2017 18:17:48 +0000
Message-ID: <27962.rc131548957@nixpkgs.nixlore.dev>
In-Reply-To: <27962.rc131543910@nixpkgs.nixlore.dev>
References: <27962@nixpkgs.nixlore.dev> <27962.rc131543910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27962#discussion_r131548957
X-GitHub-Login: Mic92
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

Is `libpcre2` already part of the dependency closure? Then we can just enable it. An alternative would be to add it only to `gitFull`. I have no strong opinion, whether it should be enabled in the `git` derivation. Purist would probably disable it, since `git` is required for `fetchgit`, while this feature seems to be mostly used in interactive environments.
