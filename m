From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plata-theme: 0.8.3 -> 0.8.7
Date: Fri, 12 Jul 2019 15:17:39 +0000
Message-ID: <64186.rc303029389@nixpkgs.nixlore.dev>
In-Reply-To: <64186.patch.c8442c7f6a3f@nixpkgs.nixlore.dev>
References: <64186@nixpkgs.nixlore.dev> <64186.patch.c8442c7f6a3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64186#discussion_r303029389
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16583,7 +16583,9 @@ in
>  
>    plano-theme = callPackage ../data/themes/plano { };
>  
> -  plata-theme = callPackage ../data/themes/plata {};
> +  plata-theme = callPackage ../data/themes/plata {
> +    inherit (mate) marco;

If `mateSupport` defaults to `true` and depends on both `gtk3` and `marco`,which default to `null`, then probably `gtk3` should be specified here too, together with `marco`.

But instead of that I would not use `null` as their default value to start with. Then no attribute would be needed here, in `callPackage`.
