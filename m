From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: symlinkJoin all plugins
Date: Fri, 26 Oct 2018 09:19:25 +0000
Message-ID: <49141.rc228459000@nixpkgs.nixlore.dev>
In-Reply-To: <49141.patch.6f7e6c0e362e@nixpkgs.nixlore.dev>
References: <49141@nixpkgs.nixlore.dev> <49141.patch.6f7e6c0e362e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49141#discussion_r228459000
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
> @@ -1,17 +1,13 @@
> [...]
> -  paths = [ zathura_core ];
> +  paths = [ zathura_core ] ++ plugins;
>  
>    buildInputs = [ makeWrapper ];
>  
>    postBuild = ''
> -    wrapProgram $out/bin/zathura --add-flags --plugins-dir=${pluginsPath}
> +    wrapProgram $out/bin/zathura --add-flags --plugins-dir="''${out}/lib/zathura"

I don't know anything about zathura, but is the wrapper still needed now that plugins are in an "usual" location ?
