From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pytrainer:_1.12.1_=E2=86=92_2.0.0?=
Date: Mon, 15 Jul 2019 19:03:30 +0000
Message-ID: <53125.rc303588588@nixpkgs.nixlore.dev>
In-Reply-To: <53125.patch.dfd1cb92fee9@nixpkgs.nixlore.dev>
References: <53125@nixpkgs.nixlore.dev> <53125.patch.dfd1cb92fee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53125#discussion_r303588588
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pytrainer/default.nix b/pkgs/applications/misc/pytrainer/default.nix
> @@ -1,57 +1,88 @@
> [...]
> -  dontPatchELF = true;
> -  dontStrip = true;
> +  LC_ALL = "en_US.UTF-8";
>  
>    checkPhase = ''
> -    ${python.interpreter} -m unittest discover
> +    env HOME=$TEMPDIR \
> +      xvfb-run -s '-screen 0 800x600x24' \

Could have
```
TZ=Europe/Kaliningrad \
LC_ALL=en_US.UTF-8 \
```
here, then I believe you can skip the `LC_ALL` field above and perhaps also remove `fix-test-tz.patch`.

I got that from https://github.com/pytrainer/pytrainer/blob/0c5272dcdacae503faa4c873451d070ae1601e47/.travis.yml#L31
