From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Tue, 24 Mar 2020 17:26:16 +0000
Message-ID: <83119.rc397332871@nixpkgs.nixlore.dev>
In-Reply-To: <83119.rc396705841@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev> <83119.rc396705841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#discussion_r397332871
X-GitHub-Login: jonringer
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

I agree that it would be nice, but I think it's out of scope of the PR, and can be done later.
