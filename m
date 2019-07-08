From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix bad patch and fix run-time dependency on gcc
Date: Mon, 08 Jul 2019 06:00:53 +0000
Message-ID: <64395.rc300931806@nixpkgs.nixlore.dev>
In-Reply-To: <64395.patch.ae2082a9a087@nixpkgs.nixlore.dev>
References: <64395@nixpkgs.nixlore.dev> <64395.patch.ae2082a9a087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64395#discussion_r300931806
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -163,9 +163,11 @@ stdenv.mkDerivation {
> [...]
>        EOS
>        )"
> -      perl -0777 -i -pe "$SCRIPT" \
> -        $out/libexec/git-core/git-{sh-setup,filter-branch,merge-octopus,mergetool,quiltimport,request-pull,stash,submodule,subtree,web--browse}
> -
> +      perl -0777 -i -pe "$SCRIPT" $out/libexec/git-core/git-sh-setup
> +      for git_script in $out/libexec/git-core/git-{filter-branch,merge-octopus,mergetool,quiltimport,request-pull,submodule,subtree,web--browse}; do
> +        isScript $git_script || (echo "$git_script is not a script. Can't patch it."; exit 1)

```suggestion
        isScript $git_script || (echo "$git_script is not a script. Can't patch it." >&2; exit 1)
```
