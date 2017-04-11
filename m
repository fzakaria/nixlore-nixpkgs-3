From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: add libs to runtime
Date: Tue, 11 Apr 2017 14:41:55 +0000
Message-ID: <24687.rc110920792@nixpkgs.nixlore.dev>
In-Reply-To: <24687.rc110389648@nixpkgs.nixlore.dev>
References: <24687@nixpkgs.nixlore.dev> <24687.rc110389648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24687#discussion_r110920792
X-GitHub-Login: zimbatm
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

The slack binary itself doesn't have libxkbfile.so as a dependency. Wouldn't the path to libkbfile be removed from the rpath in that case?
