From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[wip]_wafHook:_don=E2=80=99t_depend_directly_on?= =?utf-8?q?_python?=
Date: Thu, 14 Nov 2019 12:13:15 +0000
Message-ID: <69310.rc346278066@nixpkgs.nixlore.dev>
In-Reply-To: <69310.rc327562140@nixpkgs.nixlore.dev>
References: <69310@nixpkgs.nixlore.dev> <69310.rc327562140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69310#discussion_r346278066
X-GitHub-Login: doronbehar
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

```suggestion
        echo "Adding python to path"
```
