From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: don't leave vde1.ctl around
Date: Sat, 28 Mar 2020 22:33:59 +0000
Message-ID: <83598.rc399717615@nixpkgs.nixlore.dev>
In-Reply-To: <83598.patch.d4cbe042ef5c@nixpkgs.nixlore.dev>
References: <83598@nixpkgs.nixlore.dev> <83598.patch.d4cbe042ef5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83598#discussion_r399717615
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -938,8 +940,12 @@ def clean_up() -> None:
> [...]
>  
> -            for _, _, process, _ in vde_sockets:
> +            for _, socket, process, _ in vde_sockets:
>                  process.kill()
> +                try:
> +                    shutil.rmtree(os.path.dirname(socket))
> +                except Exception as e:
> +                    log.log("rmtree error: {}".format(str(e)))

```suggestion
                    log.log("unable to rmtree socket: {}".format(str(e)))
```
