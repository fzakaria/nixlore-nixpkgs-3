From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Mon, 23 Mar 2020 19:35:33 +0000
Message-ID: <83119.rc396706615@nixpkgs.nixlore.dev>
In-Reply-To: <83119.patch.25fea4538e47@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev> <83119.patch.25fea4538e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#discussion_r396706615
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -386,6 +416,31 @@ def generate_nix(plugins: List[Tuple[str, str, Plugin]], outfile: str):
> [...]
> +            git commit -m "vimPlugins: Update"
> +    2. If any of the plugin names were changed, add the old names as aliases in
> +    aliases.nix
> +    3. Make sure the updated {input_file} is still correctly sorted:
> +            sort -udf ./vim-plugin-names > sorted && mv sorted vim-plugin-names
> +    4. Run this script again so these changes will be reflected in the
> +    generated expressions (no need to use the --update-redirects flag again):
> +            ./update.py

It would be nicer to just generate the nice expressions in the first place. I suspect this step would be easy to miss and even easier to miss in review.
