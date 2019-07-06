From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix bad patch and fix run-time dependency on gcc
Date: Sat, 06 Jul 2019 21:05:31 +0000
Message-ID: <64395.rc300842464@nixpkgs.nixlore.dev>
In-Reply-To: <64395.patch.ae2082a9a087@nixpkgs.nixlore.dev>
References: <64395@nixpkgs.nixlore.dev> <64395.patch.ae2082a9a087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64395#discussion_r300842464
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -163,9 +163,11 @@ stdenv.mkDerivation {
>          }
>        EOS
>        )"
> -      perl -0777 -i -pe "$SCRIPT" \
> -        $out/libexec/git-core/git-{sh-setup,filter-branch,merge-octopus,mergetool,quiltimport,request-pull,submodule,subtree,web--browse}
> -
> +      perl -0777 -i -pe "$SCRIPT" $out/libexec/git-core/git-sh-setup

How come `git-sh-setup` is handled separately now?
