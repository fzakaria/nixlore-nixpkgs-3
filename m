From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] losslesscut: fix and enhance unstable version updating and fix the unstable version date
Date: Thu, 17 Dec 2026 18:59:51 +0000
Message-ID: <602117.rc4967530246@nixpkgs.nixlore.dev>
In-Reply-To: <602117.patch.1a6f1058b545@nixpkgs.nixlore.dev>
References: <602117@nixpkgs.nixlore.dev> <602117.patch.1a6f1058b545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602117#discussion_r4967530246
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/update.sh b/pkgs/by-name/lo/losslesscut/update.sh
> @@ -1,23 +1,213 @@
> [...]
> +#!nix-shell -i bash -p bash nix curl coreutils jq nix-prefetch-git nix-update yarn-berry.yarn-berry-fetcher
>  
>  set -eou pipefail
>  
> +# ARGBASH_SET_INDENT([  ])
> +# ARG_OPTIONAL_SINGLE([version],[],[Version (or unstable revision) to update to],[])
> +# ARG_HELP([])
> +# ARGBASH_GO()

I cannot in good conscinence accept a tool to generate argument parsing code when exactly one argument is needed, and this tool isn't used anywhere else in nixpkgs.

Just 

```bash
arg="${1:-}"

if [[ $arg == "--help" ]] || [[ $arg == -h* ]]; then
  # display the help message
  exit 0
fi

_arg_version=$arg
#...
```
