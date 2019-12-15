From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Sun, 15 Dec 2019 12:37:27 +0000
Message-ID: <75522.rc357975797@nixpkgs.nixlore.dev>
In-Reply-To: <75522.rc356869013@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.rc356869013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r357975797
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -1,42 +1,57 @@
> [...]
> +
>      cp $sourceRoot/opt/hopper-${rev}/bin/Hopper $out/bin/hopper
>      cp -r $sourceRoot/opt/hopper-${rev}/lib $out
>      cp -r $sourceRoot/usr/share $out/share
> -    patchelf \
> -      --set-interpreter ${stdenv.glibc}/lib/ld-linux-x86-64.so.2 \
> -      $out/bin/hopper
>    '';

done
