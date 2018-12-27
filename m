From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Thu, 27 Dec 2018 09:37:32 +0000
Message-ID: <52767.rc244116685@nixpkgs.nixlore.dev>
In-Reply-To: <52767.rc244064871@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev> <52767.rc244064871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#discussion_r244116685
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -310,6 +310,7 @@ def generate_nix(plugins: List[Tuple[str, str, Plugin]]):
>                  f"""
>    {plugin.normalized_name} = buildVimPluginFrom2Nix {{
>      name = "{plugin.normalized_name}-{plugin.version}";

Not quite as easily, because `buildVimPlugin` does its own name building. But I have pushed a new commit to add that functionality. I've also refactored the `buildVimPlugin` related functions into its own file, since `vim-utils.nix` is doing too much.
