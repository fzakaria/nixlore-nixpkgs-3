From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add pcre2 support
Date: Mon, 07 Aug 2017 13:02:22 +0000
Message-ID: <27962.rc131647960@nixpkgs.nixlore.dev>
In-Reply-To: <27962.rc131543910@nixpkgs.nixlore.dev>
References: <27962@nixpkgs.nixlore.dev> <27962.rc131543910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27962#discussion_r131647960
X-GitHub-Login: mimame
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

@vcunat only libpcre2 is recommended by git https://github.com/git/git/blob/master/Documentation/RelNotes/2.14.0.txt#L29
@Mic92 I think you're right and I've updated the pull request to disable pcre2 by default in gitMinimal
