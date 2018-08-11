From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Sat, 11 Aug 2018 22:05:45 +0000
Message-ID: <44884.rc209438561@nixpkgs.nixlore.dev>
In-Reply-To: <44884.rc209393248@nixpkgs.nixlore.dev>
References: <44884@nixpkgs.nixlore.dev> <44884.rc209393248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44884#discussion_r209438561
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/emby/default.nix b/pkgs/servers/emby/default.nix
> @@ -1,20 +1,20 @@
> [...]
>    name = "emby-${version}";
> -  version = "3.4.1.0";
> +  version = "3.5.2.0";
>  
>    src = fetchurl {
> -    url = "https://github.com/MediaBrowser/Emby/releases/download/${version}/Emby.Mono.zip";
> -    sha256 = "08jr6v8xhmiwbby0lfvpjrlma280inwh5qp6v4p93lzd07fjynh5";
> +    url = "https://github.com/MediaBrowser/Emby.Releases/releases/download/${version}/embyserver-mono_${version}.zip";

I think that is pretty user-hostile. But since we can't fix that and there is currently no way to mark a package as binary, please

- set `preferLocalBuild = true` to tell nix not to build this on hydra (as there is no building involved)
- add a comment explaining why we're fetching the binary release with the link you gave here
