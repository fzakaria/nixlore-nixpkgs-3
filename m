From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Mon, 18 Dec 2017 01:51:11 +0000
Message-ID: <31094.rc157389203@nixpkgs.nixlore.dev>
In-Reply-To: <31094.rc157388755@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.rc157388755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r157389203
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

When I drop this patch and build IBus, I get:
```
$ result/bin/ibus-setup
Traceback (most recent call last):
  File "/nix/store/rlz1ssvicswx87v2ry7pfff88chw4kic-ibus-1.5.17/share/ibus/setup/main.py", line 38, in <module>
    gi_require_version('IBus', '1.0')
  File "/nix/store/nmr66mmvhhz9qyshzv9ap72g4rjfbw5j-python3-3.6.3-env/lib/python3.6/site-packages/gi/__init__.py", line 130, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace IBus not available
```
I'll rebase it on top of current master and check if it works now, but at least it didn't back when I started this PR.
