From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Mon, 09 Mar 2020 11:09:56 +0000
Message-ID: <81833.rc389594524@nixpkgs.nixlore.dev>
In-Reply-To: <81833.patch.a3df64c8a7bd@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev> <81833.patch.a3df64c8a7bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#discussion_r389594524
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/appimage-exec.sh b/pkgs/build-support/appimage/appimage-exec.sh
> @@ -0,0 +1,142 @@
> [...]
> +
> +PATH="@path@:$PATH"
> +apprun_opt=true
> +
> +#DEBUG=0
> +
> +# src : AppImage
> +# dest : let's unpack() create the directory

```suggestion
# out : target directory, assumed to not exist yet
```
