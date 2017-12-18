From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Mon, 18 Dec 2017 04:14:51 +0000
Message-ID: <31094.rc157398632@nixpkgs.nixlore.dev>
In-Reply-To: <31094.rc157388755@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.rc157388755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r157398632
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

I've made a proper fix, see dd0db4e016ccfce8eb6b2ca3f04be71f0babc5ab.
