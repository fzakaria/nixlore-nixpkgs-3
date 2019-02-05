From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fff: 2.0 -> 2.1
Date: Tue, 05 Feb 2019 19:03:50 +0000
Message-ID: <55249.rc254003064@nixpkgs.nixlore.dev>
In-Reply-To: <55249.patch.8937aa0c6090@nixpkgs.nixlore.dev>
References: <55249@nixpkgs.nixlore.dev> <55249.patch.8937aa0c6090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55249#discussion_r254003064
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fff/default.nix b/pkgs/applications/misc/fff/default.nix
> @@ -1,24 +1,30 @@
> [...]
>  
> -  installPhase = ''
> -    install -D fff "$out/bin/fff"
> -    install -D README.md "$out/share/doc/fff/README.md"
> -    install -D fff.1 "$out/share/man/man1/fff.1"
> -    wrapProgram $out/bin/fff --prefix PATH : ${pathAdd}
> +  postInstall = ''
> +    wrapProgram "$out/bin/fff" --prefix PATH : ${pathAdd}

```suggestion
    wrapProgram "$out/bin/fff" --prefix PATH : $pathAdd
```
This way if you override `pathAdd` attribute it will be picked by `postInstall`
