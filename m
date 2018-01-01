From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux bootstrap tools: Use same derivation whether cross compiling or not
Date: Mon, 01 Jan 2018 23:57:43 +0000
Message-ID: <26883.rc159166564@nixpkgs.nixlore.dev>
In-Reply-To: <26883.patch.ab651d2c9bab@nixpkgs.nixlore.dev>
References: <26883@nixpkgs.nixlore.dev> <26883.patch.ab651d2c9bab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26883#discussion_r159166564
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
> @@ -135,13 +147,14 @@ rec {
> [...]
> +                $STRIP -s $i || true
>              fi
>          done
>  
>          nuke-refs $out/bin/*
>          nuke-refs $out/lib/*
>          nuke-refs $out/libexec/gcc/*/*/*
> +        nuke-refs $out/lib/gcc/*/*/*

This was only recently needed by cross, for reasons unknown. Should be harmless for native?
