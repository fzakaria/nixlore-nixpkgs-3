From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpcfs: init at 0.85.4
Date: Sat, 18 May 2019 12:18:17 +0000
Message-ID: <61300.rc285340383@nixpkgs.nixlore.dev>
In-Reply-To: <61300.patch.7b09727d37fc@nixpkgs.nixlore.dev>
References: <61300@nixpkgs.nixlore.dev> <61300.patch.7b09727d37fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61300#discussion_r285340383
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/cpcfs/default.nix b/pkgs/tools/filesystems/cpcfs/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace '-ltermcap' '-lncurses' \
> +      --replace '-L /usr/lib/termcap' ' '
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

```suggestion
    runHook preInstall
    mkdir -p $out/bin
```
