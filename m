From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerofree: install manpage and COPYING file
Date: Mon, 23 Nov 2020 08:11:11 +0000
Message-ID: <88927.rc528525191@nixpkgs.nixlore.dev>
In-Reply-To: <88927.patch.d80115a09b4a@nixpkgs.nixlore.dev>
References: <88927@nixpkgs.nixlore.dev> <88927.patch.d80115a09b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88927#discussion_r528525191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/zerofree/default.nix b/pkgs/tools/filesystems/zerofree/default.nix
> @@ -9,12 +14,14 @@ stdenv.mkDerivation rec {
> [...]
> +  buildInputs = [ e2fsprogs installShellFiles ];
>  
>    installPhase = ''
> -    mkdir -p $out/bin
> +    mkdir -p $out/bin $out/share/zerofree
>      cp zerofree $out/bin
> -'';
> +    cp COPYING $out/share/zerofree

```suggestion
    cp COPYING $out/share/zerofree/COPYING
```

Did you mean this? Also I don't feel comfortable to fetch a manpage from Ubuntu.
