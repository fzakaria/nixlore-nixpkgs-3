From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Mon, 07 Nov 2022 23:20:56 +0000
Message-ID: <61253.rc1015992773@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.c2fb88c4848d@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.c2fb88c4848d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r1015992773
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio-ffmpeg/default.nix b/pkgs/development/python-modules/imageio-ffmpeg/default.nix
> @@ -1,22 +1,69 @@
> [...]
> +      '"test.mp4"'
> +    substituteInPlace tests/testutils.py  --replace \
> +      'have_downloaded = False' \
> +      'have_downloaded = True'
> +  '';
> +
> +  checkPhase = ''
> +    for f in tests/test*.py; do echo ========== $f ==========; python $f; done

```suggestion
    for f in tests/test*.py; do echo ========== $f ==========; ${python.interpreter} $f; done
```
