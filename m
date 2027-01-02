From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-of-theseus: fix wrong version
Date: Sat, 02 Jan 2027 05:36:22 +0000
Message-ID: <610439.rc5120886827@nixpkgs.nixlore.dev>
In-Reply-To: <610439.patch.efba20ec3e2c@nixpkgs.nixlore.dev>
References: <610439@nixpkgs.nixlore.dev> <610439.patch.efba20ec3e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610439#discussion_r5120886827
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-of-theseus/package.nix b/pkgs/by-name/gi/git-of-theseus/package.nix
> @@ -35,6 +44,40 @@ python3Packages.buildPythonApplication {
> [...]
> +      gnugrep
> +      gnused
> +    ];
> +    text = ''
> +      # clone source repository into temporary location
> +      repository="$(mktemp -d)"
> +      trap 'rm -rf $repository' EXIT
> +      git clone --sparse --single-branch --no-tags --quiet "https://github.com/${githubOwner}/${githubRepo}.git" "$repository"

```suggestion
      git clone --sparse --single-branch --no-tags --quiet "${finalAttrs.src.meta.homepage}.git" "$repository"
```
