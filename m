From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fix vim-plugin dependencies
Date: Thu, 27 Dec 2018 00:39:02 +0000
Message-ID: <52767.rc244064871@nixpkgs.nixlore.dev>
In-Reply-To: <52767.patch.96b63961017f@nixpkgs.nixlore.dev>
References: <52767@nixpkgs.nixlore.dev> <52767.patch.96b63961017f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52767#discussion_r244064871
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -310,6 +310,7 @@ def generate_nix(plugins: List[Tuple[str, str, Plugin]]):
>                  f"""
>    {plugin.normalized_name} = buildVimPluginFrom2Nix {{
>      name = "{plugin.normalized_name}-{plugin.version}";

Would that work?

```suggestion
    version = plugin.version;
```
