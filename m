From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creddump: init at 0.3
Date: Sun, 08 Mar 2020 08:30:28 +0000
Message-ID: <78483.rc389347437@nixpkgs.nixlore.dev>
In-Reply-To: <78483.patch.d33c39cd8728@nixpkgs.nixlore.dev>
References: <78483@nixpkgs.nixlore.dev> <78483.patch.d33c39cd8728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78483#discussion_r389347437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/creddump/default.nix b/pkgs/tools/security/creddump/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # No setup.py is available
> +  dontBuild = true;
> +  doCheck = false;
> +  pythonPath = with python2Packages; [ pycrypto ];
> +  buildInput = [ python2 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

Change this here and in the other commands.

```suggestion
    mkdir -p ${placeholder "out"}/bin
```
