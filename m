From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: add libs to runtime
Date: Fri, 07 Apr 2017 13:31:39 +0000
Message-ID: <24687.rc110389648@nixpkgs.nixlore.dev>
In-Reply-To: <24687.patch.b64faa9f7404@nixpkgs.nixlore.dev>
References: <24687@nixpkgs.nixlore.dev> <24687.patch.b64faa9f7404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24687#discussion_r110389648
X-GitHub-Login: Mic92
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

I always thought, that LD_LIBRARY_PATH and `rpath` in the elf file have the same semantic. Maybe the rpath is stripped afterwards in the `fixupPhase`. Have you tried moving `patchelf` to `postFixup`?
