From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: add libs to runtime
Date: Mon, 01 May 2017 09:08:29 +0000
Message-ID: <24687.rc114110961@nixpkgs.nixlore.dev>
In-Reply-To: <24687.rc110389648@nixpkgs.nixlore.dev>
References: <24687@nixpkgs.nixlore.dev> <24687.rc110389648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24687#discussion_r114110961
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
> @@ -73,7 +73,8 @@ in stdenv.mkDerivation {
>  
>      # Fix the symlink
>      rm $out/bin/slack
> -    ln -s $out/lib/slack/slack $out/bin/slack
> +    makeWrapper $out/lib/slack/slack $out/bin/slack \
> +      --set LD_LIBRARY_PATH ${rpath}

And I guess `--set` as opposed to addition means that OpenGL drivers are not found. It is an Electron application, so it would use GPU to offload part of the rendering, right?
