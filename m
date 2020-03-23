From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Mon, 23 Mar 2020 20:55:28 +0000
Message-ID: <83119.rc396750684@nixpkgs.nixlore.dev>
In-Reply-To: <83119.rc396707492@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev> <83119.rc396707492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#discussion_r396750684
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -386,6 +416,31 @@ def generate_nix(plugins: List[Tuple[str, str, Plugin]], outfile: str):
> [...]
> +        f"""\
> +Redirects have been detected and {input_file} has been updated. Please take the
> +following steps:
> +    1. Go ahead and commit just the updated expressions as you intended to do:
> +            git add {output_file}
> +            git commit -m "vimPlugins: Update"
> +    2. If any of the plugin names were changed, add the old names as aliases in
> +    aliases.nix

I would propose to keep that file (or an equivalent file) but just add entries in the form of

```
old_name = throw "${old_name} was renamed to ${new_name}. Please use that instead" # added on yyyy-dd-mm
```

Since just doing the rename without any notification would be confusing to end users. We could then drop the throw lines once they're "old enough" (maybe 2 releases or something, see https://github.com/NixOS/rfcs/pull/33).

So either way we'd still need a file that keeps track of name changes.
