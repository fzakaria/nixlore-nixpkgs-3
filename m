From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: use autoPatchelfHook, wrap properly
Date: Fri, 17 Jan 2020 16:14:45 +0000
Message-ID: <77850.rc368017310@nixpkgs.nixlore.dev>
In-Reply-To: <77850.patch.78dbfe34956a@nixpkgs.nixlore.dev>
References: <77850@nixpkgs.nixlore.dev> <77850.patch.78dbfe34956a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77850#discussion_r368017310
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -51,61 +69,46 @@ let
> [...]
>  
> -    mv ./usr/share $out/share
> -    mv $out/opt/Signal $out/libexec
> -    rmdir $out/opt
> +    mv usr/share $out/share
> +    mv opt/Signal $out/lib
>  
>      chmod -R g-w $out

Optional: We should be able to drop this as well as Nix normalizes the permissions / the store is read-only (or am I missing something).
