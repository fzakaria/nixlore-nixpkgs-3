From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Sun, 15 Dec 2019 13:30:59 +0000
Message-ID: <75522.rc357979052@nixpkgs.nixlore.dev>
In-Reply-To: <75522.rc356871877@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.rc356871877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r357979052
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -1,42 +1,57 @@
> [...]
>  
>    installPhase = ''
>      mkdir -p $out/bin
>      mkdir -p $out/lib
>      mkdir -p $out/share
> +
>      cp $sourceRoot/opt/hopper-${rev}/bin/Hopper $out/bin/hopper
>      cp -r $sourceRoot/opt/hopper-${rev}/lib $out

`libpthread_workqueue.so.0` might come from https://github.com/mheily/libpwq
