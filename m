From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Tue, 24 Mar 2020 19:32:11 +0000
Message-ID: <83119.rc397409722@nixpkgs.nixlore.dev>
In-Reply-To: <83119.rc396705841@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev> <83119.rc396705841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#discussion_r397409722
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -386,6 +416,31 @@ def generate_nix(plugins: List[Tuple[str, str, Plugin]], outfile: str):
> [...]
> +following steps:
> +    1. Go ahead and commit just the updated expressions as you intended to do:
> +            git add {output_file}
> +            git commit -m "vimPlugins: Update"
> +    2. If any of the plugin names were changed, add the old names as aliases in
> +    aliases.nix
> +    3. Make sure the updated {input_file} is still correctly sorted:
> +            sort -udf ./vim-plugin-names > sorted && mv sorted vim-plugin-names

Now that the `--update-rewrite` flag is gone and we're modifying the input file without user input we might as well sort it while we're at it. As @timokau points out it is basically free.
