From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dupeguru: init at 4.0.4
Date: Wed, 11 Dec 2019 22:04:14 +0000
Message-ID: <75054.rc356859616@nixpkgs.nixlore.dev>
In-Reply-To: <75054.patch.c2cf629a20c9@nixpkgs.nixlore.dev>
References: <75054@nixpkgs.nixlore.dev> <75054.patch.c2cf629a20c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75054#discussion_r356859616
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    make qt/dg_rc.py
> +    make pyc
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    make PREFIX=$out install --assume-old=all --assume-old=pyc

```suggestion
    installFlags = [
      "PREFIX=${placeholder ''out''}"
      "--assume-old=all"
      "--assume-old=pyc"
    ];
```
