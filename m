From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[wip]_wafHook:_don=E2=80=99t_depend_directly_on?= =?utf-8?q?_python?=
Date: Tue, 24 Sep 2019 11:30:22 +0000
Message-ID: <69310.rc327562140@nixpkgs.nixlore.dev>
In-Reply-To: <69310.patch.2adb73a20144@nixpkgs.nixlore.dev>
References: <69310@nixpkgs.nixlore.dev> <69310.patch.2adb73a20144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69310#discussion_r327562140
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/wafHook/setup-hook.sh b/pkgs/development/tools/build-managers/wafHook/setup-hook.sh
> @@ -10,6 +10,11 @@ wafConfigurePhase() {
>          wafConfigureFlags="${prefixKey:---prefix=}$prefix $wafConfigureFlags"
>      fi
>  
> +    if ! command -v python >/dev/null 2>&1; then
> +	echo "Adding python to path"

NB: it would be cool to have a nix bash library for this kind of situation. I had added nix_debug / nix_info in pkgs/development/interpreters/lua-5/setup-hook.sh for instance (that act conditionnaly on NIX_DEBUG). 

the indentation seems off.
