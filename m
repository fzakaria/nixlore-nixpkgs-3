From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Mon, 18 Dec 2017 01:57:52 +0000
Message-ID: <31094.rc157389595@nixpkgs.nixlore.dev>
In-Reply-To: <31094.rc157388755@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.rc157388755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r157389595
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh
> @@ -35,6 +35,10 @@ wrapGAppsHook() {
>      gappsWrapperArgs+=(--prefix $v : "$dummy")
>    done
>  
> +  if [ -d "$prefix/lib/girepository-1.0" ]; then
> +    gappsWrapperArgs+=(--prefix GI_TYPELIB_PATH : "$prefix/lib/girepository-1.0")

It doesn't work without this patch, even when rebased on top of `master`. Should I open a separate issue? Or is this an adequate fix?
