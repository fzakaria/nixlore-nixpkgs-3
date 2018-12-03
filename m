From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrcpy: 1.3 -> 1.5
Date: Mon, 03 Dec 2018 09:12:55 +0000
Message-ID: <51427.rc238188167@nixpkgs.nixlore.dev>
In-Reply-To: <51427.rc238186485@nixpkgs.nixlore.dev>
References: <51427@nixpkgs.nixlore.dev> <51427.rc238186485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51427#discussion_r238188167
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -22,8 +22,14 @@ stdenv.mkDerivation rec {
> [...]
> -    sha256 = "02szi8w3w0lacyz42hlayxififi863qpm63yg9qir3jcl2vs7vdk";
> +    sha256 = "015j1h161c8s2vyh5rbpj0q473zbp5sygw5y7cyv59237d703kcb";
>    };
> +  postPatch = ''
> +    substituteInPlace app/src/screen.c \
> +      --replace "SDL_RENDERER_ACCELERATED" "SDL_RENDERER_ACCELERATED || SDL_RENDERER_SOFTWARE"
> +    substituteInPlace app/src/command.c \
> +      --replace 'const char *const adb_cmd[] = {"shell", "rm", path};' 'const char *const adb_cmd[] = {"shell", "rm", "-f", path};'

When copying over the prebuilt binary, it also copies the permissions of the nix store, and thus it cannot delete normally.
