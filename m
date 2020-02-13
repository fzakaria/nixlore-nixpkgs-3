From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: patch configure after the autoreconf phase, not before it
Date: Thu, 13 Feb 2020 18:33:28 +0000
Message-ID: <80006.rc379043068@nixpkgs.nixlore.dev>
In-Reply-To: <80006.patch.aaa60de8d7a4@nixpkgs.nixlore.dev>
References: <80006@nixpkgs.nixlore.dev> <80006.patch.aaa60de8d7a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80006#discussion_r379043068
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>  
>    hardeningDisable = [ "format" ];
>  
> -  postPatch = ''
> +  preConfigure = ''
>      sed -i "s,/bin/stty,$(type -p stty),g" configure

Doing this still sounds more natural to me:

```suggestion
  postPatch = ''
    sed -i "s,/bin/stty,$(type -p stty),g" configure.in
```

Ideally we would fix this upstream by adding `--with-stty` configure flag or something.
