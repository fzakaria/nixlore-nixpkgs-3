From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Mon, 23 Mar 2020 20:53:09 +0000
Message-ID: <83119.rc396749401@nixpkgs.nixlore.dev>
In-Reply-To: <83119.rc396706615@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev> <83119.rc396706615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#discussion_r396749401
X-GitHub-Login: ryneeverett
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

It would be nice if multiple invocations were not necessary but I think this script would then need to automatically commit the update before updating the redirects. It seems like if this was all done at once in one commit it would be harder hard to review than if the updates were separated from the redirect updates as I suggest.
