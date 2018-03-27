From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meta: Simplify platform check logic
Date: Tue, 27 Mar 2018 15:51:06 +0000
Message-ID: <37918.rc177476602@nixpkgs.nixlore.dev>
In-Reply-To: <37918.patch.f8ed783f4f0f@nixpkgs.nixlore.dev>
References: <37918@nixpkgs.nixlore.dev> <37918.patch.f8ed783f4f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37918#discussion_r177476602
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -175,8 +175,9 @@ let
>    checkMeta = meta: if shouldCheckMeta then lib.remove null (lib.mapAttrsToList checkMetaAttr meta) else [];
>  
>    checkPlatform = attrs:
> -    (!(attrs ? meta.platforms) || lib.any (lib.meta.platformMatch hostPlatform) attrs.meta.platforms) &&
> -    (!(attrs ? meta.badPlatforms && lib.any (lib.meta.platformMatch hostPlatform) attrs.meta.badPlatforms));
> +    (lib.any (lib.meta.platformMatch hostPlatform)
> +             (attrs.meta.platforms or lib.platforms.all)) &&
> +    (! lib.elem hostPlatform.system (attrs.meta.badPlatforms or []));

This is definitely wrong, we want platformMatch semantics here too right?
