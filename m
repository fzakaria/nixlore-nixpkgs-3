From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fruzzy: init at 2019-10-28
Date: Mon, 02 Mar 2020 17:02:38 +0000
Message-ID: <81440.rc386523585@nixpkgs.nixlore.dev>
In-Reply-To: <81440.patch.a478f09d4b28@nixpkgs.nixlore.dev>
References: <81440@nixpkgs.nixlore.dev> <81440.patch.a478f09d4b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81440#discussion_r386523585
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -214,6 +217,28 @@ self: super: {
>      dependencies = with super; [ super.self ];
>    });
>  
> +  fruzzy = let # until https://github.com/NixOS/nixpkgs/pull/67878 is merged, there's no better way to install nim libraries with nix
> +    nimpy = fetchTarball "https://github.com/yglukhov/nimpy/archive/master.tar.gz";
> +    binaryheap = fetchTarball "https://github.com/bluenote10/nim-heap/archive/master.tar.gz";

this only works locally, you need to use `fetchurl` + sha256

```
access to URI 'https://github.com/yglukhov/nimpy/archive/master.tar.gz' is forbidden in restricted mode
```
