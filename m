From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Sat, 11 Aug 2018 11:43:26 +0000
Message-ID: <44884.rc209424803@nixpkgs.nixlore.dev>
In-Reply-To: <44884.rc209393248@nixpkgs.nixlore.dev>
References: <44884@nixpkgs.nixlore.dev> <44884.rc209393248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44884#discussion_r209424803
X-GitHub-Login: bachp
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

I think `fetchFromGitHub` only works for git repositories. This is a binary artifact created from the build.
