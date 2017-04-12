From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: add libs to runtime
Date: Wed, 12 Apr 2017 11:14:07 +0000
Message-ID: <24687.rc111122599@nixpkgs.nixlore.dev>
In-Reply-To: <24687.rc110389648@nixpkgs.nixlore.dev>
References: <24687@nixpkgs.nixlore.dev> <24687.rc110389648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24687#discussion_r111122599
X-GitHub-Login: abbradar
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

@zimbatm It wouldn't if you set dontPatchELF = true or do your patching in postFixup (I personally prefer the former). It is trimmed by patchelf --shrink-rpath in the fixup phase.
